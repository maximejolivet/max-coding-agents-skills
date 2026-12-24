---
name: migration
description: "Relit une migration Doctrine avant exécution : perte de données, cohérence up et down, verrouillage de table, compatibilité zero-downtime. À utiliser quand Maxime a généré ou écrit une migration. Sous-skill de /max:php."
---

# Relecture de migration Doctrine

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session. Une migration est une action destructive : aucune exécution sans accord.
2. Lire `<max>/stacks/symfony/index.md`, section `dev`, partie schéma.

## Étapes

1. Trouver la migration à relire : la plus récente dans `migrations/`, ou celle que Maxime désigne.
2. Lister chaque opération SQL : `CREATE`, `ALTER`, `DROP`, `UPDATE`, `TRUNCATE`.
3. Vérifier les critères du tableau ci-dessous, puis proposer la correction.
4. Pour une opération destructive, proposer le découpage en trois temps : ajouter la nouvelle colonne ou table, faire écrire le code dans les deux, puis migrer les données et supprimer l'ancien.

| Sévérité | Critère |
| :-- | :-- |
| Bloquant | `DROP TABLE` ou `DROP COLUMN` sans migration de données ; `TRUNCATE` ; réduction de taille de colonne qui tronque ; `down()` absent ou non inverse |
| Important | `ALTER` sur une grande table sans estimation ; index sans `CONCURRENTLY` sur PostgreSQL ; colonne `NOT NULL` sans valeur par défaut ; `UPDATE` massif sans `WHERE` |
| Zero-downtime | renommage de colonne ; suppression d'une colonne encore lue par le code ; changement de type |

## Points d'arrêt

- Table volumineuse, taille inconnue : demander la taille avant de valider.
- Opération bloquante : demander la fenêtre de déploiement.

## Ce qu'il ne fait pas

- Ne lance pas `doctrine:migrations:migrate`.
- Ne modifie pas une migration déjà jouée en production : une nouvelle migration corrige.

## Annexe

Verdict par migration : bloquant, important ou ok. Pour chaque point : opération, risque, correction proposée.
