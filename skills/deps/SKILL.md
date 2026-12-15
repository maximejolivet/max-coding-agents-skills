---
name: deps
description: "Met à jour les dépendances d'un projet par lots de risque croissant - liste les paquets en retard et les PR Renovate ou Dependabot, classe les montées en patch, mineure et majeure, lit les notes des majeures, applique un lot à la fois avec tests et lint, puis prépare une PR en Draft par lot. À utiliser quand Maxime veut mettre à jour les dépendances, traiter les PR Renovate ou Dependabot, rattraper un retard de versions, ou invoque /max:deps."
argument-hint: "[paquet | lot | 'tout']"
---

# Mise à jour des dépendances

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session. Elle donne la branche par défaut.
2. Détecter la stack : suivre `<max>/stacks/DETECT.md`, nature **dev**. Le runner donne les commandes de test et de lint.
3. Relever le gestionnaire et le lockfile (`package-lock.json`, `composer.lock`, `poetry.lock`, `go.sum`, `Cargo.lock`…).

## Étapes

1. **Lister.** Lancer la commande de l'écosystème qui liste les paquets en retard (`npm outdated`, `composer outdated`, `pip list --outdated`, `go list -m -u all`, `cargo outdated` si installé). Lister aussi les PR ouvertes par Renovate ou Dependabot : `gh pr list --search "author:app/renovate OR author:app/dependabot"`.
2. **Classer** en trois lots : patch, mineure, majeure. Une majeure à changement cassant connu a son lot à part.
3. **Lire les notes** de chaque majeure (changelog du paquet ou release GitHub). Repérer les appels touchés dans le code avec une recherche sur les imports et les noms d'API.
4. **Appliquer un lot** sur une branche `chore/deps-<lot>` depuis la branche par défaut à jour. Monter les versions avec le gestionnaire du projet, jamais à la main dans le lockfile. Lancer les tests et le lint du runner.
5. **Isoler un échec.** Si le lot casse, retirer les paquets fautifs par moitiés jusqu'au coupable, puis le traiter dans un lot dédié.
6. **Auditer le lot.** Confier la recherche de vulnérabilités connues à l'agent `max:dependencies-auditor`, avec la liste exacte des paquets montés.
7. **Préparer une PR en Draft par lot** avec `/max:pull-request`. Le corps donne un tableau : paquet, version avant, version après, risque, résultat des tests.

## Points d'arrêt

- Notes de version d'une majeure introuvables : arrêter sur ce paquet et demander.
- Une adaptation du code dépasse quelques lignes : passer par `/max:refactor`, sur accord.
- Le lockfile change des paquets hors de ceux visés : arrêter et expliquer l'écart.
- Push ou ouverture de PR : accord explicite pour chaque lot.

## Ce qu'il ne fait pas

- Ne supprime aucune dépendance sans accord.
- Ne modifie pas un lockfile à la main.
- N'installe pas un outil d'audit absent : il le note « (indispo) ».
- Ne met pas à jour les images Docker ni les actions GitHub : `/max:docker` et `/max:ci`.
- Ne lance pas l'audit complet d'infrastructure : `/max:security`.
