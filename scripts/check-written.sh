#!/bin/sh
# Hook PostToolUse (Write|Edit) : contrôle le fichier écrit selon son type.
#  - hooks/hooks.json : JSON valide, sinon tous les garde-fous sont inactifs ;
#  - skills/<nom>/SKILL.md : name égal au dossier, « À utiliser » et sans chevrons dans description,
#    lien vers references/regles.md ;
#  - *.sh : shellcheck -s sh (signalé si shellcheck est absent).
# Lit le JSON sur stdin ; sans python3, analyse le JSON brut.
# Sortie 2 = problème renvoyé à Claude sur stderr.

raw=$(cat)
path=""
if command -v python3 >/dev/null 2>&1; then
  path=$(printf '%s' "$raw" | python3 -c 'import json,sys
try:
    print(json.load(sys.stdin).get("tool_input", {}).get("file_path", ""))
except Exception:
    pass' 2>/dev/null)
fi
if [ -z "$path" ]; then
  path=$(printf '%s' "$raw" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
fi

problems=""
add() {
  problems="${problems}max: $1
"
}

case "$path" in
  */hooks/hooks.json)
    if command -v python3 >/dev/null 2>&1 &&
       ! python3 -c 'import json,sys; json.load(open(sys.argv[1], encoding="utf-8"))' "$path" 2>/dev/null; then
      add "hooks.json : JSON invalide, les garde-fous ne sont plus actifs."
    fi
    ;;
  */skills/*/SKILL.md)
    dir=$(basename "$(dirname "$path")")
    name=$(sed -n 's/^name:[[:space:]]*//p' "$path" | head -n 1)
    [ "$name" = "$dir" ] || add "SKILL.md : name '$name' différent du dossier '$dir'."
    desc=$(sed -n 's/^description:[[:space:]]*//p' "$path" | head -n 1)
    printf '%s' "$desc" | grep -q 'À utiliser' || add "SKILL.md : description sans « À utiliser »."
    printf '%s' "$desc" | grep -q '[<>]' && add "SKILL.md : description avec des chevrons."
    grep -q 'references/regles.md' "$path" || add "SKILL.md : pas de lien vers references/regles.md."
    ;;
  *.sh)
    if command -v shellcheck >/dev/null 2>&1; then
      out=$(shellcheck -s sh "$path" 2>&1) || add "shellcheck : $(printf '%s' "$out" | head -n 5)"
    else
      add "shellcheck absent : contrôle de $path non exécuté."
    fi
    ;;
esac

if [ -n "$problems" ]; then
  printf '%s' "$problems" >&2
  exit 2
fi
exit 0
