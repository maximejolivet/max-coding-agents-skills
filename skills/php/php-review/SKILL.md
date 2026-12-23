---
name: php-review
description: "Relit un diff PHP ou Symfony (staged, non staged, ou un fichier donné) : architecture, sécurité, Doctrine, tests, PSR-12. À utiliser quand Maxime demande une revue de code PHP avant commit. Sous-skill de /max:php ; pour la revue générale avant merge, voir /max:review."
---

# Revue de code PHP et Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`, si le projet est Symfony.

## Étapes

1. Prendre le périmètre : `git diff --cached` ; sinon `git diff` ; sinon le fichier ou dossier donné.
2. Relire chaque fichier du périmètre selon les axes ci-dessous.

| Gravité | Axe | Exemples |
| :-- | :-- | :-- |
| Bloquant | Architecture | logique métier dans un contrôleur ; import Symfony dans le Domain ; `$_GET` ou `Request` dans un service applicatif |
| Bloquant | Sécurité | SQL concaténé au lieu de paramètres ; `\|raw` sur donnée non fiable ; route sans contrôle d'accès ; secret en dur ; upload sans contrôle du MIME |
| Important | Doctrine | N+1 ; `flush()` dans une boucle ; cascade absente ; colonne filtrée sans index |
| Important | Tests | classe métier sans test ; cas limites absents ; base mockée en fonctionnel |
| Suggestion | Conventions | écarts PSR-12 ; méthode de plus de 30 lignes ; injection par `new` au lieu du constructeur |

3. Classer chaque remarque par gravité, avec `fichier:ligne` et une correction.

## Points d'arrêt

- Périmètre vide : le dire et s'arrêter.
- Un secret trouvé : citer `fichier:ligne`, ne jamais recopier la valeur, et signaler la rotation.

## Ce qu'il ne fait pas

- Ne poste pas de commentaire sur une PR sans accord.
- Ne corrige rien : la correction revient à l'auteur ou à `/max:dev`.

## Annexe

Liste par gravité : bloquant, important, suggestion. Pour chaque remarque : fichier et ligne, problème, exemple de correction.
