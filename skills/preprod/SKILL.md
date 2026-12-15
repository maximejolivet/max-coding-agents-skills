---
name: preprod
description: "Contrôle un projet avant mise en production - branche par défaut à jour, CI verte sur la cible, tests et build reproduits, migrations en attente, variables présentes, changements risqués, plan de retour arrière - et rend un verdict go ou no-go, chaque contrôle marqué passé, échoué ou non vérifié. Ne déploie rien. À utiliser quand Maxime prépare une mise en production, un déploiement ou une release, ou invoque /max:preprod."
argument-hint: "[tag | commit | environnement]"
---

# Contrôle avant production

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Détecter la stack : suivre `<max>/stacks/DETECT.md`, nature **deploy**. Le runner fixe les commandes de test et de build.

## Étapes

1. **Fixer la cible** : tag ou commit à déployer, environnement (production par défaut, à confirmer), version précédente pour le retour arrière.
2. **Vérifier l'état git** : arbre propre, cible présente sur la branche par défaut à jour (`git fetch`, puis `git rev-list --count HEAD..origin/<défaut>`).
3. **Vérifier la CI** sur la cible : `gh run list --branch <défaut> --limit 3`. Relever le résultat réel.
4. **Reproduire les tests et le build** avec le runner. Un outil absent se note « (indispo) ».
5. **Examiner les changements risqués** : `git diff <précédent>..<cible> --stat`, puis recherche de `DROP`, de renommage d'URL, de changement de format et de flags à activer. Pour chaque migration en attente, vérifier qu'elle est réversible et sans verrou long (`/max:migrate-db` si doute).
6. **Vérifier les variables** avec `/max:env` pour la cible, et retenir les manquantes.
7. **Rendre le verdict** en tableau : contrôle, résultat (passé, échoué, non vérifié), preuve. Go seulement si aucun contrôle n'échoue et aucun bloquant n'est non vérifié.

## Points d'arrêt

- Échec ou non-vérifié sur les tests, la CI ou le retour arrière : no-go.
- Migration destructive ou non réversible : accord explicite de Maxime, avec plan de données.
- Cible ambiguë (plusieurs environnements ou tags) : demander.

## Ce qu'il ne fait pas

- Ne déploie, ne promeut et ne lance aucun workflow de déploiement, sans accord.
- Ne lance aucune migration sur un environnement partagé.
- Ne crée ni tag ni release : `/max:release`.
- Ne vérifie pas la production elle-même : il indique ce qu'il faut regarder après le déploiement.
