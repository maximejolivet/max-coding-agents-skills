---
name: command
description: "Écrit une commande console Symfony, avec arguments, options, validation, sortie SymfonyStyle et gestion d'erreur. À utiliser quand Maxime demande une commande bin/console ou une tâche de batch. Sous-skill de /max:php."
---

# Commande console Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`.
3. Relever les commandes existantes : `bin/console list`, et les fichiers de `src/Command/`.

## Étapes

1. Nommer la commande selon le format `app:domaine:action`, en reprenant le préfixe du projet.
2. Écrire la classe avec `#[AsCommand(name, description)]`, les arguments et les options déclarés dans `configure()`.
3. Garder la commande mince : elle lit les entrées, appelle un service injecté par le constructeur, affiche le résultat.
4. Afficher avec `SymfonyStyle` : `title()`, `table()`, `progressBar()`, puis `success()` ou `error()` pour le verdict. Renvoyer `Command::SUCCESS` ou `Command::FAILURE`.
5. Si la commande modifie des données, ajouter `--dry-run`, qui décrit les changements sans les persister.
6. Dans une boucle sur de nombreuses entités, `flush()` et `clear()` tous les 100 éléments.
7. Lancer `bin/console <nom> --help` et un passage en `--dry-run` avant toute exécution réelle.

## Points d'arrêt

- La commande doit écrire en production : demander l'accord avant de l'exécuter.

## Ce qu'il ne fait pas

- Ne met pas de logique métier dans la classe de commande.
- N'exécute pas la commande sur une base réelle sans accord.

## Annexe

La classe de commande complète, avec imports, attribut, configuration et `execute()`.
