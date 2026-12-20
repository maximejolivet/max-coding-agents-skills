#!/bin/sh
# Hook PreToolUse (Write|Edit) : refuse d'écrire un fichier de secrets (.env, .env.*, *.pem, *.key).
# .env.example reste permis. Lit le JSON sur stdin ; sans python3, analyse le JSON brut.
# Sortie 2 = écriture refusée, le message va sur stderr.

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

journal() {
  d="${XDG_STATE_HOME:-$HOME/.local/state}/max"
  mkdir -p "$d" 2>/dev/null && printf '%s %s %s\n' "$(date '+%Y-%m-%dT%H:%M:%S')" "$(basename "$0")" "$1" >> "$d/refus.log" 2>/dev/null
}

base=$(basename "$path")
case "$base" in
  .env.example) exit 0 ;;
  .env|.env.*|*.pem|*.key)
    journal "écriture de fichier de secrets refusée"
    echo "max: écriture de $base refusée : fichier de secrets. Demander à l'utilisateur de l'écrire lui-même." >&2
    exit 2
    ;;
esac
exit 0
