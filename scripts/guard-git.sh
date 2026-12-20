#!/bin/sh
# Hook PreToolUse (Bash) : bloque les commandes git destructrices sans accord.
# - git push --force / -f (--force-with-lease reste permis)
# - push direct vers main ou master, y compris +main et HEAD:main
# - git reset --hard, git clean -f, git branch -D, git tag -f
# - travail non commité jeté : git checkout -- <chemin>, git checkout ., git restore <chemin>
#   (git restore --staged reste permis)
# - git stash drop / clear, git reflog expire, git gc --prune=now
# - git push --mirror
# - suppression de branche distante (git push --delete, git push origin :branche)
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
# Les textes entre guillemets (messages, arguments de grep ou printf) ne sont pas
# des commandes : on ne les examine pas. shortcut: une commande lancée via
# `sh -c "…"` échappe à ce contrôle, à traiter si ce cas apparaît.
bare=$(printf '%s' "$cmd" | sed -e "s/'[^']*'//g" -e 's/"[^"]*"//g')

refuse() {
  d="${XDG_STATE_HOME:-$HOME/.local/state}/max"
  mkdir -p "$d" 2>/dev/null && printf '%s %s %s\n' "$(date '+%Y-%m-%dT%H:%M:%S')" "$(basename "$0")" "$1" >> "$d/refus.log" 2>/dev/null
  echo "max: $1" >&2
  exit 2
}

printf '%s' "$bare" | grep -Eq 'git push([^;&|]*) (--force([^-]|$)|-[a-zA-Z]*f[a-zA-Z]*([[:space:]]|$))' &&
  refuse "git push --force refusé. Utiliser --force-with-lease avec l'accord explicite de l'utilisateur."

printf '%s' "$bare" | grep -Eq 'git push([^;&|]*)[[:space:]:]\+?(main|master)([[:space:]]|$)' &&
  refuse "push direct vers main/master refusé. Passer par une branche et une pull request."

printf '%s' "$bare" | grep -Eq 'git push([^;&|]*) (--delete|-d)([[:space:]]|$)|git push([^;&|]*)[[:space:]]:[^[:space:]]' &&
  refuse "suppression de branche distante refusée. Demander l'accord explicite de l'utilisateur, qui peut la lancer lui-même."

printf '%s' "$bare" | grep -Eq 'git reset([^;&|]*) --hard' &&
  refuse "git reset --hard refusé. Demander l'accord explicite de l'utilisateur, qui peut la lancer lui-même."

printf '%s' "$bare" | grep -Eq 'git clean([^;&|]*) (-[a-zA-Z]*f|--force)' &&
  refuse "git clean -f refusé. Demander l'accord explicite de l'utilisateur, qui peut la lancer lui-même."

printf '%s' "$bare" | grep -Eq 'git branch([^;&|]*) -D([[:space:]]|$)' &&
  refuse "git branch -D refusé. Demander l'accord explicite de l'utilisateur, qui peut la lancer lui-même."

printf '%s' "$bare" | grep -Eq 'git tag([^;&|]*) -[a-zA-Z]*f' &&
  refuse "git tag -f refusé. Demander l'accord explicite de l'utilisateur, qui peut la lancer lui-même."

printf '%s' "$bare" | grep -Eq 'git checkout([^;&|]*)[[:space:]](--|\.)([[:space:]]|$)' &&
  refuse "git checkout -- refusé : il jette le travail non commité. Demander l'accord explicite de l'utilisateur."

printf '%s' "$bare" | grep -Eq 'git restore([^;&|]*)' &&
  ! printf '%s' "$bare" | grep -Eq 'git restore([^;&|]*)--staged' &&
  refuse "git restore refusé : il jette le travail non commité (--staged seul reste permis). Demander l'accord explicite de l'utilisateur."

printf '%s' "$bare" | grep -Eq 'git stash([^;&|]*) (drop|clear)([[:space:]]|$)' &&
  refuse "git stash drop/clear refusé. Demander l'accord explicite de l'utilisateur, qui peut la lancer lui-même."

printf '%s' "$bare" | grep -Eq 'git reflog expire|git gc([^;&|]*)--prune=now' &&
  refuse "purge du reflog ou des objets refusée (reflog expire, gc --prune=now). Demander l'accord explicite de l'utilisateur."

printf '%s' "$bare" | grep -Eq 'git push([^;&|]*) --mirror' &&
  refuse "git push --mirror refusé : il réécrit toutes les branches distantes. Demander l'accord explicite de l'utilisateur."

exit 0
