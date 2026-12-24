---
name: upgrade
description: "Prépare une montée de version PHP ou Symfony : versions cibles, deprecations, breaking changes, bundles incompatibles, plan de migration ordonné. À utiliser quand Maxime veut passer à une nouvelle version de PHP ou de Symfony. Sous-skill de /max:php."
---

# Montée de version PHP ou Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`, table « Versions » et « Ce qui varie ».
3. Relever la version actuelle de PHP et de Symfony dans `composer.json`, et la version cible demandée.

## Étapes

1. Vérifier le chemin : Symfony se monte mineure par mineure. Une majeure se prépare sur la dernière mineure de la branche actuelle, après avoir corrigé ses dépréciations.
2. Lancer les constats : `bin/console debug:container --deprecations`, puis la suite de tests avec le bridge PHPUnit de Symfony.
3. Lister les bundles tiers et leur compatibilité avec la version cible, sur leurs sites officiels ou via Packagist.
4. Écrire le plan dans cet ordre :
   1. Monter `composer.json` sur une version à la fois.
   2. Résoudre les conflits de dépendances.
   3. Corriger les dépréciations.
   4. Mettre à jour les recettes Flex et la configuration.
   5. Adapter le code aux breaking changes.
   6. Lancer les tests et corriger les régressions.
5. Pour PHP, relever les usages sensibles : enums, `readonly`, propriétés dynamiques, fonctions natives retirées, consulter la page des migrations php.net de la version cible.

## Points d'arrêt

- Version cible qui n'est plus supportée : le signaler et demander la version à viser.
- Un bundle tiers ne supporte pas la cible : demander s'il faut le remplacer ou attendre.
- Montée sur la branche de production : demander l'accord et la fenêtre de déploiement.

## Ce qu'il ne fait pas

- Ne monte pas les versions sans accord sur le plan.
- Ne déclare pas une version supportée sans l'avoir vérifiée sur `symfony.com/releases` ou la page PHP.

## Annexe

Résumé de la montée, breaking changes, dépréciations, dépendances tierces à mettre à jour, plan ordonné avec le test à lancer après chaque étape.
