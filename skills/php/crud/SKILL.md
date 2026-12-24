---
name: crud
description: "Scaffolde un CRUD Symfony complet pour une entité : entité Doctrine, repository, contrôleur, form type, templates Twig et tests. À utiliser quand Maxime veut une ressource complète rapidement. Sous-skill de /max:php."
---

# CRUD Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, sections `core` et `dev`.
3. Repérer l'architecture : Twig présent ou API seule, API Platform présent, couches Domain, Application, Infrastructure.

## Étapes

1. Poser la liste des champs, types, relations et contraintes. Si elle manque, la demander.
2. Écrire l'entité avec attributs `#[ORM\...]` et `#[Assert\...]`. Hors architecture hexagonale, des setters sont acceptés.
3. Écrire le repository, qui étend `ServiceEntityRepository`.
4. Écrire le contrôleur avec `#[Route]` et `#[IsGranted]` sur chaque action : `index`, `show`, `new`, `edit`, `delete`.
5. Écrire le form type avec labels et contraintes cohérents avec l'entité.
6. Écrire les templates Twig si le projet est web : `index`, `show`, `new`, `edit`, et les partials `_form` et `_delete_form`.
7. Écrire les tests : unitaire pour l'entité, fonctionnel pour les routes.
8. Générer la migration avec `doctrine:migrations:diff` et la relire. Ne pas la lancer ici.

Nommage : routes `app_<entite>_<action>`, templates `<entite>/<action>.html.twig`, flash `success` ou `error`.

## Points d'arrêt

- Champs ou relations non précisés : poser la question avant d'écrire.
- Le projet a une architecture hexagonale : confirmer la couche d'accueil avant d'écrire.

## Ce qu'il ne fait pas

- N'exécute pas la migration.
- Ne crée pas de DTO ni de ressource API Platform : ce sont les sous-skills `dto` et `api-platform`.

## Annexe

Chaque fichier avec son chemin complet, dans l'ordre : entité, migration, repository, form, contrôleur, templates, tests.
