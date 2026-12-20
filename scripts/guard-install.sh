#!/bin/sh
# Hook PreToolUse (Bash) : refuse les installations à l'échelle de la machine sans accord
# (regles.md, section 3 : « Rien n'est installé sans accord »).
# Visé : brew install/tap, apt install, npm -g, cargo install, gem install, curl | sh.
# Non visé : les installations de projet (npm ci, composer install, pip dans un venv).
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

printf '%s' "$cmd" | grep -Eq '(brew|apt|apt-get) (install|tap)|npm (install|i|add) (-g|--global)|cargo install|gem install|curl[^|;&]*\|[[:space:]]*(sudo[[:space:]]+)?(sh|bash)' || exit 0

d="${XDG_STATE_HOME:-$HOME/.local/state}/max"
mkdir -p "$d" 2>/dev/null && printf '%s %s %s\n' "$(date '+%Y-%m-%dT%H:%M:%S')" "$(basename "$0")" "installation système refusée" >> "$d/refus.log" 2>/dev/null
echo "max: installation système refusée. Demander l'accord explicite de l'utilisateur, qui peut la lancer lui-même avec !." >&2
exit 2
