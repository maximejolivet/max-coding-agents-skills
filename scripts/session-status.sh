#!/bin/sh
# Hook SessionStart : une ligne d'état de l'outillage Max (version, gitleaks, shellcheck).
root="${CLAUDE_PLUGIN_ROOT:-.}"
v=$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$root/.claude-plugin/plugin.json" 2>/dev/null | head -n 1)
g=absent
command -v gitleaks >/dev/null 2>&1 && g=ok
s=absent
command -v shellcheck >/dev/null 2>&1 && s=ok
echo "max ${v:-inconnue} · gitleaks: $g · shellcheck: $s"
exit 0
