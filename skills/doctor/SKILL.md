---
name: doctor
description: "Vérifie l'outillage de Max sur cette machine - version chargée, git, gh et son authentification, gitleaks, shellcheck, python3, jq, rtk - et que chaque hook de hooks/hooks.json pointe sur un script présent et exécutable. Lecture seule : n'installe rien. À utiliser quand un garde-fou ne réagit pas, quand une commande manque, ou quand Maxime invoque /max:doctor."
---

# Diagnostic de l'outillage

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session. La section 3 (rien n'est installé sans accord) s'applique.

## Étapes

1. **Version chargée.** `sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "<max>/.claude-plugin/plugin.json" | head -n 1`. Noter la version ; si le dossier n'est pas celui du plugin chargé, le dire.
2. **Outils.** Pour chacun de `git`, `gh`, `gitleaks`, `shellcheck`, `python3`, `jq`, `rtk` : `command -v <outil> >/dev/null 2>&1`. Présent ou « absent ».
3. **Authentification gh.** Seulement si `gh` est présent : `gh auth status >/dev/null 2>&1`. Noter « connecté » ou « non connecté ». Ne jamais afficher le compte ni le jeton.
4. **Hooks.** Vérifier que `<max>/hooks/hooks.json` est du JSON valide (`python3 -m json.tool` ou `jq empty`). Puis, pour chaque commande `${CLAUDE_PLUGIN_ROOT}/<chemin>` du fichier, tester `test -x "<max>/<chemin>"`.
5. **Rendre le tableau.** Une ligne par outil et par hook : état, à quoi il sert pour Max, et pour un outil absent, la commande d'installation écrite en texte (par exemple `brew install gitleaks`). Ne rien lancer.

## Points d'arrêt

- `hooks.json` est invalide : le dire en tête du rapport. Tous les garde-fous sont inactifs tant qu'il ne l'est pas.
- Un script de hook manque ou n'est pas exécutable : le nommer, sans le réparer.
- Un outil absent bloque un garde-fou : `gitleaks` absent fait refuser tout commit. Le dire, avec la conséquence.
- Le plugin chargé ne correspond pas à la version du dépôt : demander de lancer `/reload-plugins`, puis relancer le diagnostic.

## Ce qu'il ne fait pas

- N'installe, ne met à jour et ne désinstalle aucun outil, même avec `brew` ou `npm -g` disponibles : l'utilisateur les lance lui-même avec `!`.
- N'affiche aucun jeton, compte ou configuration de `gh`, ni le contenu des fichiers de secrets.
- Ne lance pas `tests/check.sh` : c'est le rôle de `/max:versioning` et du garde-fou de commit.
- Ne modifie pas `hooks/hooks.json` ni les scripts.
