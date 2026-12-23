---
name: api-doc
description: "Écrit la documentation OpenAPI d'un contrôleur API Symfony, en attributs OA de NelmioApiDocBundle. À utiliser quand Maxime demande de documenter une API ou un contrôleur. Sous-skill de /max:php."
---

# Documentation OpenAPI d'un contrôleur Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`.
3. Vérifier que `nelmio/api-doc-bundle` figure dans `composer.json`. Sinon, s'arrêter (voir Points d'arrêt).

## Étapes

1. Lire le contrôleur cible, puis les DTO d'entrée et de sortie qu'il utilise.
2. Pour chaque méthode, relever la route, les paramètres `path` et `query`, le body et le type de retour.
3. Écrire les attributs au-dessus de la méthode : `OA\Tag`, `OA\Parameter`, `OA\RequestBody` pour POST, PUT et PATCH, puis `OA\Response`.
4. Ne documenter que les codes que la méthode peut vraiment renvoyer. Codes courants : 200, 201 (POST), 204 (DELETE), 400, 401, 403, 404, 422.
5. Vérifier : `bin/console debug:router` pour les routes, puis `bin/console nelmio:apidoc:dump` pour générer le JSON.

## Points d'arrêt

- Bundle absent : demander l'accord avant de l'ajouter à `composer.json`.
- Un schéma reste inconnu car le DTO n'existe pas : le signaler et proposer de le créer avec `/max:php` (sous-skill `dto`).

## Ce qu'il ne fait pas

- Ne modifie pas la logique du contrôleur.
- N'ajoute pas de dépendance sans accord.

## Annexe

Les attributs OA prêts à coller au-dessus de chaque méthode, avec le chemin du fichier.
