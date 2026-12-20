---
name: stack-add
description: "Ajoute une stack au plugin Max - ajoute sa détection dans stacks/detect.sh, crée son index.md de ressource, met à jour le tableau de stacks/detect.md, puis lance tests/check.sh. Ne vaut que dans le dépôt max-coding-agents-skills. À utiliser quand Maxime veut que Max reconnaisse une nouvelle techno ou un nouveau framework, ou invoque /max:stack-add."
argument-hint: "[identifiant de la stack]"
---

# Ajouter une stack

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Vérifier que le dossier courant est le dépôt Max : `grep -q '"name": "max"' .claude-plugin/marketplace.json`. Sinon, arrêter et le dire.
3. Lire la section « Ajouter une stack » et la forme d'une ressource dans `<max>/stacks/detect.md`. Ces règles ne se répètent pas ici.

## Étapes

1. **Nommer la stack et trouver un modèle.** Identifiant en minuscules et tirets, nature (langage, framework, parent éventuel). Demander si l'identifiant existe déjà ou si le parent est ambigu. Repérer dans `stacks/detect.sh` une stack voisine (même langage ou framework parent) et copier sa structure.
2. **Ajouter la détection** dans `stacks/detect.sh` : la ligne `emit framework <id> …` et, s'il y a un parent, le `case` correspondant.
3. **Créer l'INDEX et mettre à jour DETECT.** Créer `stacks/<id>/index.md` avec `## core` et les seules sections utiles aux natures de skill. Dans `stacks/detect.md`, ajouter l'identifiant au tableau `framework` et retirer la stack du tableau des indices sans ressource.
4. **Tester la détection** sur un dépôt d'essai créé hors du dépôt Max : `sh stacks/detect.sh <dossier>` doit annoncer la nouvelle stack.
5. **Lancer `sh tests/check.sh`** et rendre le résultat tel quel.

## Points d'arrêt

- La techno n'a pas de fichier marqueur fiable : demander le marqueur avant d'écrire la détection.
- `tests/check.sh` échoue : corriger si la cause est dans la stack ; sinon arrêter et montrer la sortie.
- L'identifiant existe déjà : demander de le fusionner ou de le renommer.

## Ce qu'il ne fait pas

- Ne modifie aucun skill : une techno tient dans deux fichiers, `detect.sh` et `index.md`, plus le tableau.
- N'installe pas la techno cible et ne la lance pas.
- Ne monte pas la version du plugin (`/max:versioning`) et ne commit pas (`/max:commit`).
