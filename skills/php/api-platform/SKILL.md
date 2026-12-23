---
name: api-platform
description: "Configure une ressource API Platform dans un projet Symfony : opérations, filtres, pagination, groupes de sérialisation, validations et sécurité. À utiliser quand Maxime expose ou modifie une ressource API Platform. Sous-skill de /max:php."
---

# Ressource API Platform

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`.
3. Relever la version de `api-platform/core` dans `composer.json`. La version 3.x et plus utilise `#[ApiResource]` avec `operations: [...]`. La 2.x utilise `itemOperations` et `collectionOperations`, et ce skill ne couvre pas la 2.x sans accord.

## Étapes

1. Lire l'entité ou le DTO à exposer, et les voters existants.
2. Déclarer uniquement les opérations voulues (`GetCollection`, `Get`, `Post`, `Put`, `Patch`, `Delete`). Une opération absente reste absente.
3. Définir les groupes : `read` pour la sortie, `write` pour l'entrée, et des groupes dédiés si la liste et le détail diffèrent.
4. Ajouter les filtres (`SearchFilter`, `DateFilter`, `OrderFilter`, `BooleanFilter`) sur les seules propriétés filtrées en pratique.
5. Régler la pagination : `paginationItemsPerPage`, `paginationMaximumItemsPerPage`. Ne désactiver la pagination que sur une petite collection bornée.
6. Sécuriser chaque opération : `security` par opération, `securityPostDenormalize` si la comparaison porte sur l'ancien état, voter pour la logique complexe.
7. Lancer `bin/console debug:router` et les tests fonctionnels de la ressource.

## Points d'arrêt

- Besoin d'un State Provider ou d'un State Processor : les écrire seulement si le CRUD Doctrine standard ne suffit pas, et le dire avant.
- Ressource exposée sans authentification : demander la confirmation explicite.

## Ce qu'il ne fait pas

- N'expose pas une entité entière sans groupes de sérialisation.
- Ne crée pas de migration de schéma : c'est le rôle du sous-skill `migration`.

## Annexe

L'attribut `#[ApiResource]` complet, avec les groupes, les filtres et la configuration de sécurité, prêt à coller sur l'entité ou le DTO.
