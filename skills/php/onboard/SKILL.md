---
name: onboard
description: "Écrit un guide d'onboarding technique d'un projet PHP ou Symfony à partir du code : stack, installation, architecture, commandes, conventions, points d'attention. À utiliser quand un nouveau développeur arrive sur le projet. Sous-skill de /max:php."
---

# Guide d'onboarding PHP et Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/skills/onboarding/SKILL.md` : il porte la procédure générale, ce sous-skill n'ajoute que le cadre PHP.

## Étapes

1. Relever la stack depuis `composer.json`, `.env`, `docker-compose.yml`, `bin/console about`.
2. Relever l'installation réelle : commandes du `README`, du `Makefile`, du `composer.json` (scripts). Les lancer avant de les écrire.
3. Décrire l'architecture à partir de `src/` : couches, pattern, conventions de nommage.
4. Lister les commandes utiles : tests, PHPStan, CS-Fixer, migrations, cache.
5. Noter les points d'attention : fichiers sensibles, dépendances en fin de support, zones de dette.

## Points d'arrêt

- Une commande du README échoue : la noter dans le guide, ne pas la corriger.
- Pas de `README` : demander à Maxime s'il faut en écrire un.

## Ce qu'il ne fait pas

- N'écrit que ce qui est vérifiable dans le code ou à l'exécution.
- Ne suppose pas l'architecture à partir du nom d'un dossier.

## Annexe

Document Markdown, dans l'ordre : stack, installation, architecture, commandes, conventions, points d'attention. Chaque affirmation renvoie à un fichier.
