---
name: dto
description: "Écrit des DTO PHP readonly, en entrée, en sortie ou en commande CQRS, avec validation et mapping depuis ou vers une entité Doctrine. À utiliser quand Maxime demande un DTO ou une couche d'entrée pour une API. Sous-skill de /max:php."
---

# DTO PHP

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`.
3. Vérifier PHP 8.2 ou plus dans `composer.json` : les classes `readonly` en dépendent.

## Étapes

1. Choisir le type : entrée (création ou modification), sortie (lecture), ou commande et requête CQRS.
2. Écrire la classe `final readonly`, avec les propriétés promues dans le constructeur.
3. Pour l'entrée, ajouter les `#[Assert\...]` et ne garder que les champs que le client peut modifier.
4. Pour la sortie, écrire la méthode statique `fromEntity()`. Elle ne fait aucun accès lazy inattendu.
5. Nommer `Create{Entite}Dto`, `Update{Entite}Dto` ou `{Entite}Dto`.
6. Écrire un test unitaire du mapping si la classe contient plus qu'une affectation.

## Points d'arrêt

- Le DTO doit porter une règle métier : la mettre dans le Domain, pas dans le DTO.
- Le projet est sous PHP antérieur à 8.2 : demander si une classe non `readonly` est acceptable.

## Ce qu'il ne fait pas

- Ne dépend ni de Doctrine ni de Symfony, sauf les attributs `Assert`.
- N'ajoute pas de logique de persistance.

## Annexe

Les classes DTO complètes, avec imports, validation et méthodes de mapping.
