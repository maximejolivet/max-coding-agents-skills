---
name: fixtures
description: "Écrit des fixtures de test pour des entités Doctrine, avec des données réalistes et des relations résolues, en Alice ou en DoctrineFixturesBundle. À utiliser quand Maxime a besoin de jeux de données pour les tests fonctionnels. Sous-skill de /max:php."
---

# Fixtures de test

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session. Les données fictives sont la règle : aucune donnée client.
2. Lire `<max>/stacks/symfony/index.md`, section `core`.

## Étapes

1. Lire l'entité cible, ses attributs Doctrine et ses contraintes `#[Assert\...]`.
2. Repérer le format en place : `fixtures/*.yaml` (Alice), `src/DataFixtures/*.php` (DoctrineFixturesBundle), `tests/fixtures/` ou `tests/DataFixtures/`. Utiliser celui qui existe.
3. Écrire les entités référencées en premier, avec des références nommées.
4. Écrire au moins 5 entrées valides : cas nominal, valeurs aux limites, un champ optionnel à `null`, une valeur longue proche de la taille de la colonne.
5. Écrire les fixtures invalides dans un groupe à part, pour tester la validation.
6. Utiliser des données françaises fictives et cohérentes : noms, emails en `example.com`, téléphones et adresses au format français, dates plausibles.

## Points d'arrêt

- Aucun format en place : proposer DoctrineFixturesBundle et attendre l'accord avant de l'installer.
- Le projet contient de vraies données dans ses fixtures : le signaler, ne pas les recopier.

## Ce qu'il ne fait pas

- Ne charge pas les fixtures dans une base partagée.
- N'utilise jamais de vraie adresse, de vrai SIRET ni de vraie donnée personnelle.

## Annexe

Le fichier de fixtures complet, avec les références nécessaires aux relations, et la commande pour le charger (`doctrine:fixtures:load --env=test`).
