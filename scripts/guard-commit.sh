#!/bin/sh
# Hook PreToolUse (Bash) sur git commit :
# - refuse une signature IA dans le message (Co-Authored-By d'une IA, « Generated with Claude ») ;
# - refuse un commit dont les fichiers indexés contiennent un secret (gitleaks, s'il est installé) ;
# - lance tests/check.sh à la racine du dépôt, s'il existe (dépôt du plugin Max).
# Lit le JSON de l'évènement sur stdin. Sans python3, analyse le JSON brut.
# Sortie 2 = commande refusée, le message va sur stderr.

raw=$(cat)
cmd=""
if command -v python3 >/dev/null 2>&1; then
  cmd=$(printf '%s' "$raw" | python3 -c 'import json,sys
try:
    print(json.load(sys.stdin).get("tool_input", {}).get("command", ""))
except Exception:
    pass' 2>/dev/null)
fi
if [ -z "$cmd" ]; then
  cmd=$(printf '%s' "$raw" | sed -n 's/.*"command"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
fi
[ -n "$cmd" ] || cmd=$raw

refuse() {
  d="${XDG_STATE_HOME:-$HOME/.local/state}/max"
  mkdir -p "$d" 2>/dev/null && printf '%s %s %s\n' "$(date '+%Y-%m-%dT%H:%M:%S')" "$(basename "$0")" "$1" >> "$d/refus.log" 2>/dev/null
  echo "max: $1" >&2
  exit 2
}

printf '%s' "$cmd" | grep -Eq 'git commit' || exit 0

printf '%s' "$cmd" | grep -Eiq 'co-authored-by:[^"]*(claude|anthropic|copilot|gpt|cursor)|generated with \[?claude|noreply@anthropic\.com' &&
  refuse "commit avec signature IA refusé. Pas d'attribution à une IA dans le message de commit."

case "$(git branch --show-current 2>/dev/null)" in
  main|master) refuse "commit direct sur la branche par défaut refusé. Passer par une branche de travail (/max:switch feat/<slug>)." ;;
esac

if command -v gitleaks >/dev/null 2>&1; then
  gitleaks git --pre-commit --staged --redact >/dev/null 2>&1
  rc=$?
  if [ "$rc" = "1" ]; then
    refuse "secret détecté dans les fichiers indexés (gitleaks). Retirer le secret, puis recommencer. La valeur n'est pas affichée : lancer gitleaks git --pre-commit --staged --redact pour le détail."
  fi
  [ "$rc" = "0" ] || refuse "gitleaks n'a pas pu analyser le commit (code $rc). Corriger l'installation ou retirer gitleaks, puis recommencer."
else
  refuse "gitleaks absent : le scan des secrets est obligatoire avant commit. Installer gitleaks (brew install gitleaks), puis recommencer."
fi

if [ -f tests/check.sh ]; then
  if ! out=$(sh tests/check.sh 2>&1); then
    printf '%s\n' "$out" | tail -n 20 >&2
    refuse "tests/check.sh a échoué : corriger avant le commit."
  fi
fi

exit 0
