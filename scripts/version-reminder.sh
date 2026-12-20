#!/bin/sh
# Hook Stop : rappelle l'incrément de version quand skills/ ou agents/ changent sans que la version bouge.
# Ne s'exécute que dans le dépôt du plugin Max (présence de .claude-plugin/plugin.json).

[ -f .claude-plugin/plugin.json ] || exit 0

base=main
git rev-parse --verify -q origin/main >/dev/null 2>&1 && base=origin/main

changed=$( (git diff --name-only "$base" -- skills agents; git ls-files --others --exclude-standard -- skills agents) 2>/dev/null | head -n 1)
[ -n "$changed" ] || exit 0

now=$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' .claude-plugin/plugin.json | head -n 1)
was=$(git show "$base:.claude-plugin/plugin.json" 2>/dev/null | sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)

if [ -n "$now" ] && [ "$now" = "$was" ]; then
  echo "max: skills/ ou agents/ modifiés sans incrément de version (encore $now). Chaque PR ajoute 0.0.1 (/max:versioning)." >&2
fi
exit 0
