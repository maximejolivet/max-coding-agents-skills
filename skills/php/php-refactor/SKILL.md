---
name: php-refactor
description: "Refactore une classe ou un fichier PHP ou Symfony en respectant la séparation Domain, Application, Infrastructure et les principes SOLID, sans changer le comportement. À utiliser quand Maxime demande un refactoring d'un code PHP. Sous-skill de /max:php."
---

# Refactoring PHP et Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`.
3. Pour un gros projet, lire `<max>/agents/codebase-surveyor.md` avant de toucher la zone.

## Étapes

1. Lire la classe ou le fichier cible et les tests qui le couvrent. Sans test, en écrire un de caractérisation d'abord.
2. Repérer l'architecture : hexagonale, MVC classique, ou DDD.
3. Lister les écarts, par ordre d'impact :
   - Domain qui importe Symfony, Doctrine ou l'Infrastructure.
   - Contrôleur ou listener qui porte de la logique métier : la déplacer vers un use case.
   - Méthode de plus de 20 lignes : extraire en méthodes privées nommées par intention.
   - Classe de plus de 250 lignes : séparer les responsabilités.
   - Conditions imbriquées : retours anticipés ou stratégie.
4. Appliquer un changement à la fois. Relancer les tests après chacun.
5. Expliquer chaque décision en une ligne, avec le code avant et après.

## Points d'arrêt

- Un test échoue après un changement : revenir en arrière et le signaler, ne pas adapter le test.
- Le refactoring change un comportement : le sortir du refactoring et demander l'accord.

## Ce qu'il ne fait pas

- Ne crée pas d'interface pour une seule implémentation, hors Domain.
- Ne crée pas d'abstraction pour un seul cas d'usage.
- Ne renomme pas sans raison.

## Annexe

Par changement : ce qui change et pourquoi, code avant et après, fichiers impactés. Un ordre d'exécution où le code compile à chaque étape.
