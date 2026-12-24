---
name: phpstan
description: "Corrige les erreurs PHPStan d'un projet PHP ou Symfony en résolvant leur cause, sans jamais masquer ni baisser le niveau. À utiliser quand Maxime demande de corriger PHPStan. Sous-skill de /max:php."
---

# Correction des erreurs PHPStan

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lancer `sh "<max>/stacks/detect.sh"` : la ligne `language	php` doit sortir.

## Règles absolues

- Jamais de `@phpstan-ignore-*`.
- Jamais de baisse du niveau dans `phpstan.neon`.
- Jamais d'entrée dans `ignoreErrors`.
- Chaque correction résout la cause, pas le symptôme.

## Étapes

1. Lancer `vendor/bin/phpstan analyse` et garder la sortie. Sans sortie, rien n'est « corrigé ».
2. Trier les erreurs par fichier, puis par type.
3. Corriger selon le type :

| Erreur | Correction |
| :-- | :-- |
| Appel sur valeur nullable | décider si `null` est légitime ; le gérer, ne pas poser `?->` par défaut |
| Type de retour incorrect | écrire le bon type ; une union si plusieurs |
| Propriété non initialisée | valeur par défaut, nullable, ou initialisation au constructeur |
| Code mort | supprimer, après avoir écarté la réflexion et le conteneur |
| Génériques | `@template`, `@extends`, `Collection<int, Entite>` |

4. Relancer PHPStan après chaque lot et confirmer le nombre d'erreurs.

## Points d'arrêt

- Une correction exige de changer un comportement : demander l'accord.
- Un niveau plus strict est demandé : le faire dans un commit à part.

## Ce qu'il ne fait pas

- Ne désactive aucune règle.
- Ne déclare pas un contrôle passé sans sortie de PHPStan.

## Annexe

Pour chaque erreur corrigée : erreur d'origine, fichier et ligne, correction, explication si elle n'est pas évidente.
