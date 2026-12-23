---
name: php-debug
description: "Trouve la cause d'une erreur PHP ou Symfony à partir d'une stacktrace, d'un log ou d'un comportement inattendu, puis propose le correctif. À utiliser quand Maxime colle une erreur Symfony, Doctrine ou Messenger. Sous-skill de /max:php."
---

# Débogage PHP et Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`, si le projet est Symfony.

## Étapes

1. Remonter la stacktrace jusqu'à la première frame de code applicatif. Ignorer les frames internes de Symfony et de Doctrine.
2. Classer l'erreur selon la table ci-dessous et lancer le diagnostic correspondant.
3. Vérifier l'hypothèse dans le code avant de la nommer.
4. Donner la cause en une phrase, puis le correctif.

| Symptôme | Vérification |
| :-- | :-- |
| 404 | `bin/console debug:router` |
| 403 | voters, firewall, `config/packages/security.yaml` |
| 500 | `var/log/dev.log` ou `var/log/prod.log` |
| Modification sans effet | `bin/console cache:clear`, OPcache |
| `MappingException`, `QueryException`, `TableNotFoundException` | attributs de l'entité, syntaxe DQL, migrations jouées |
| Message Messenger non traité ou handler muet | `bin/console messenger:failed:show`, `#[AsMessageHandler]`, routage |

Outils complémentaires : `debug:container`, `debug:event-dispatcher`, `doctrine:schema:validate`.

## Points d'arrêt

- Pas d'erreur reproductible ni de log : demander la commande exacte ou l'étape qui échoue.
- Trois hypothèses infirmées de suite : arrêter, nommer l'hypothèse restante et demander une information précise.

## Ce qu'il ne fait pas

- Ne vide pas de cache de production ni ne touche à une base partagée sans accord.

## Annexe

1. **Diagnostic** : la cause en une phrase.
2. **Explication** : pourquoi l'erreur se produit, avec `fichier:ligne`.
3. **Correctif** : le code corrigé.
4. **Prévention** : ce qui l'éviterait à l'avenir, si c'est utile.
