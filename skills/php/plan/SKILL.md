---
name: plan
description: "Planifie l'implémentation d'une feature ou d'un ticket dans un projet PHP ou Symfony : fichiers à créer ou modifier, ordre compilable à chaque étape, tests, risques. À utiliser avant d'écrire du code non trivial. Sous-skill de /max:php."
---

# Plan d'implémentation PHP et Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`, si le projet est Symfony.
3. Lire `<max>/skills/dev/SKILL.md` si le plan doit mener à une implémentation.

## Étapes

1. Reformuler le besoin en une phrase, et la faire valider.
2. Relever l'existant : classes et fichiers touchés, patterns déjà en place, contraintes.
3. Ordonner les étapes pour que le code compile et que les tests passent à chaque étape.
4. Pour chaque étape, noter le fichier, ce qui change, pourquoi, et la dépendance avec les autres.
5. Lister les fichiers à créer (chemin, couche, namespace) et ceux à modifier (nature, risque).
6. Lister les tests à écrire : unitaires, fonctionnels, cas limites.
7. Lister les risques : migrations, configuration, compatibilité ascendante.
8. Donner une complexité : simple, modérée ou complexe, avec le nombre de fichiers.

## Points d'arrêt

- Changement de schéma ou nouvelle dépendance : le signaler dans le plan et attendre l'accord.
- Une solution suppose un refactoring préalable : le proposer comme étape séparée.

## Ce qu'il ne fait pas

- N'écrit pas le code : c'est `/max:dev` qui l'implémente.
- Ne propose pas d'abstraction qui n'a qu'un seul usage.

## Annexe

Le plan numéroté, puis trois listes : fichiers à créer, fichiers à modifier, risques. Chaque liste tient en cinq éléments ; au-delà, grouper.
