---
name: preprod
description: "Contrôle un projet avant mise en production - branche par défaut à jour, CI verte sur la cible, tests et build reproduits, migrations en attente, variables présentes, changements risqués, plan de retour arrière - et rend un verdict go ou no-go, chaque contrôle marqué passé, échoué ou non vérifié. Ne déploie rien. À utiliser quand Maxime prépare une mise en production, un déploiement ou une release, ou invoque /max:preprod."
argument-hint: "[tag | commit | environnement]"
---

# Contrôle avant production

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Détecter la stack : suivre `<max>/stacks/detect.md`, nature **deploy**. Le runner fixe les commandes de test et de build.

## Étapes

1. **Fixer la cible et l'état git.** Tag ou commit à déployer, environnement (production par défaut, à confirmer), version précédente pour le retour arrière. Arbre propre, cible présente sur la branche par défaut à jour (`git fetch`, puis `git rev-list --count HEAD..origin/<défaut>`).
2. **Vérifier la CI et reproduire le build.** `gh run list --branch <défaut> --limit 3` sur la cible, puis tests et build avec le runner. Un outil absent se note « (indispo) ».
3. **Examiner le risque.** `git diff <précédent>..<cible> --stat`, puis recherche de `DROP`, de renommage d'URL, de changement de format et de flags à activer. Pour chaque migration en attente, vérifier qu'elle est réversible et sans verrou long (`/max:migrate-db` si doute). Lancer `/max:env` pour la cible, et vérifier que la version précédente est disponible (tag ou image).
4. **Rendre le verdict** en tableau : contrôle, résultat (passé, échoué, non vérifié), preuve. Go seulement si aucun contrôle n'échoue et aucun bloquant n'est non vérifié.

## Points d'arrêt

- Échec ou non-vérifié sur les tests, la CI ou le retour arrière : no-go.
- Migration destructive ou non réversible : accord explicite de Maxime, avec plan de données.
- Cible ambiguë (plusieurs environnements ou tags) : demander.

## Ce qu'il ne fait pas

- Ne déploie, ne promeut et ne lance aucun workflow de déploiement, sans accord.
- Ne lance aucune migration sur un environnement partagé.
- Ne crée ni tag ni release : `/max:release`.
- Ne vérifie pas la production elle-même : il indique ce qu'il faut regarder après le déploiement.
