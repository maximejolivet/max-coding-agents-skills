---
name: onboarding
description: "Prépare un nouveau contributeur ou une reprise de projet - vérifie que les commandes d'installation, de lancement et de test de la documentation fonctionnent, note ce qui manque ou ne marche plus, puis rédige une fiche « travailler ici » courte - prérequis, commandes, conventions, pièges. À utiliser quand Maxime reprend un dépôt après une pause, accueille quelqu'un sur un projet, ou invoque /max:onboarding."
argument-hint: "[dépôt | dossier]"
---

# Onboarding

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Détecter la stack : suivre `<max>/stacks/DETECT.md`, section `core`. Le runner fixe les commandes.
3. Lire `README.md`, `CONTRIBUTING.md`, `CLAUDE.md`, `docs/` et `.github/` s'ils existent.

## Étapes

1. **Confronter la documentation au code.** Relever les commandes annoncées dans les documents et les comparer aux fichiers réels : `Makefile`, `scripts` de `package.json` ou `composer.json`, `docker-compose*`. Chaque écart est noté.
2. **Lister les commandes** par usage : installation, lancement, tests, lint, base de données (migrations, jeux de données).
3. **Vérifier dans l'ordre, sans rien installer.** Une dépendance absente se note « (indispo) » et attend l'accord. Les commandes qui écrivent (migration, seed) ne tournent que sur un environnement local, et sur accord.
4. **Relever les conventions** : branche, commits, PR, langue, selon `CONTRIBUTING.md` puis `regles.md`.
5. **Rédiger la fiche** (modèle de l'annexe), 40 lignes au plus, et la montrer. L'écrire dans `CONTRIBUTING.md` ou `docs/onboarding.md` sur accord.
6. **Lister les écarts** entre documentation et réalité, en question séparée.

## Points d'arrêt

- Une installation ou une migration échoue : noter la sortie sans secret, ne pas bricoler.
- Des secrets sont nécessaires : lister leurs noms et demander où les obtenir. Ne jamais les écrire dans la fiche (`/max:env`).
- La documentation est déjà complète et à jour : le dire, ne rien réécrire.

## Ce qu'il ne fait pas

- N'installe rien et ne migre aucune base partagée.
- Ne copie aucune valeur de `.env`.
- Ne réécrit pas le README entier : il propose une section.
- N'explique pas le code en détail : c'est `/max:explain`.

## Annexe

```markdown
# Travailler sur <projet>

## Prérequis
## Démarrer
## Tester et vérifier
## Conventions
## Pièges connus
```
