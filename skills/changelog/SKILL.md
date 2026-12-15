---
name: changelog
description: "Tient à jour le CHANGELOG.md d'un projet - lit les commits et PR fusionnés depuis la dernière version taguée, les classe par catégorie Keep a Changelog (ajouts, changements, corrections, retraits, sécurité), rédige une entrée lisible par un non-développeur, ajoute seulement ce qui manque dans la section non publiée, et montre le diff avant écriture. À utiliser quand Maxime demande un changelog, veut compléter les notes avant une release, ou invoque /max:changelog."
argument-hint: "[version cible | 'non publié']"
---

# Changelog

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `CHANGELOG.md` et `CONTRIBUTING.md` s'ils existent. Un changelog existant fixe le format ; sans lui, prendre Keep a Changelog.

## Étapes

1. **Trouver la base.** Lancer `git describe --tags --abbrev=0`. Sans tag, demander la version de départ avant de lire tout l'historique.
2. **Lister les changements.** Lancer `git log <tag>..HEAD --no-merges --oneline` et `gh pr list --state merged --base <défaut> --json number,title,labels,mergedAt`.
3. **Classer** chaque entrée d'après son type `type(scope)` ou son label de PR. Les `chore`, `test` et `ci` sans effet pour l'utilisateur sont omis, sauf demande.
4. **Rédiger** une ligne par entrée, pour un lecteur qui n'a pas lu le code : sans hash, sans jargon interne, avec le numéro de PR.
5. **Comparer** à la section « Non publié » existante. Une entrée déjà présente n'est pas dupliquée.
6. **Montrer le diff** de `CHANGELOG.md`, puis écrire le fichier sur accord. Vérifier l'ordre des versions et le lien de comparaison en bas.

## Points d'arrêt

- Un commit ou une PR mentionne un client, un secret ou une donnée réelle : le retirer de l'entrée, le dire, ne pas le recopier.
- Changement cassant sans marquage : le signaler et demander la catégorie.
- Aucun tag ni aucune version cible : demander.

## Ce qu'il ne fait pas

- Ne choisit pas le numéro de version : c'est `/max:release`.
- Ne crée pas de tag, ne commit pas, ne publie rien sans accord.
- Ne réécrit pas une section déjà publiée.
- Ne recopie pas une description de PR brute.
