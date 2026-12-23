---
name: deprecations
description: "Repère le code obsolète d'un projet PHP ou Symfony (deprecations PHP, annotations, API Symfony retirées) et propose le remplacement. À utiliser quand Maxime veut un état des lieux des dépréciations. Sous-skill de /max:php."
---

# Détection des deprecations

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`, table « Ce qui varie ».
3. Relever la version de PHP et de Symfony dans `composer.json`.

## Étapes

1. Lancer les sources de vérité avant de lire le code : `bin/console debug:container --deprecations`, et le journal `deprecation` dans `var/log/` s'il existe.
2. Chercher les motifs Symfony obsolètes dans `src/` et `config/` : annotations `@Route`, `@ORM`, `@Assert`, `ContainerAwareTrait`, `ContainerAwareCommand`, `AbstractController::getDoctrine()`, `EventSubscriberInterface` remplacé par `#[AsEventListener]`.
3. Chercher les fonctions PHP dépréciées dans la version cible : consulter la page des dépréciations PHP de php.net pour cette version.
4. Confronter chaque motif à la version réelle du projet. Une API encore valide dans la version en place n'est pas une dépréciation.
5. Proposer le remplacement, avec la version de suppression si elle est connue.

## Points d'arrêt

- Version de PHP ou de Symfony indéterminée : le dire et demander.
- Plus de 50 occurrences : présenter le compte par catégorie et demander par quoi commencer.

## Ce qu'il ne fait pas

- N'applique pas les remplacements : ce rôle revient au sous-skill `upgrade` ou à une revue à part.
- N'affirme pas une version de suppression qu'il n'a pas vérifiée.

## Annexe

Par occurrence : fichier, ligne, code déprécié, remplacement, version de suppression. Puis un résumé : total, répartition par catégorie, priorité.
