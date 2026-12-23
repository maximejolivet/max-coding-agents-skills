---
name: php-performance
description: "Audite les performances d'un projet PHP ou Symfony : requêtes N+1, flush dans une boucle, hydratation Doctrine, caches manquants, appels HTTP synchrones. À utiliser quand Maxime soupçonne une lenteur côté PHP ou Doctrine. Sous-skill de /max:php ; pour une optimisation mesurée, voir /max:perf."
---

# Audit de performance PHP et Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `dev`.

## Étapes

1. Délimiter le périmètre : fichiers donnés, ou dépôts et contrôleurs touchés par la demande.
2. Relever les motifs suivants, par ordre de gravité.

| Gravité | Motif |
| :-- | :-- |
| Bloquant | N+1 : boucle qui accède à une relation lazy ; `flush()` dans une boucle ; `SELECT *` sur une table large ; `WHERE` ou `ORDER BY` sans index |
| Important | hydratation complète alors que peu de champs servent ; collection entière chargée en mémoire ; requête coûteuse non mise en cache ; appel HTTP synchrone dans une requête web, sans timeout |
| Suggestion | requête Doctrine dans un template Twig ; filtre coûteux sur une grande collection |

3. Pour chaque motif trouvé, donner le gain attendu, sans chiffre inventé.
4. Si Maxime veut un gain mesuré, passer à `/max:perf`.

## Points d'arrêt

- Aucun motif trouvé : le dire, ne pas inventer de problème.
- Correction qui change des résultats (pagination, cache partagé) : demander l'accord.

## Ce qu'il ne fait pas

- Ne mesure pas en production.
- N'applique pas les corrections sans demande explicite.

## Annexe

Pour chaque constat : fichier et ligne, gravité, code actuel, code proposé, gain attendu.
