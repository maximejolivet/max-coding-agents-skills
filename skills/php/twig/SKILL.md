---
name: twig
description: "Audite un template Twig : sécurité (XSS, CSRF), performance (requêtes dans les vues, collections), accessibilité, bonnes pratiques et structure. À utiliser pour relire un template ou un dossier templates/. Sous-skill de /max:php."
---

# Audit de templates Twig

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`.

## Étapes

1. Prendre le périmètre : le template donné, ou les fichiers modifiés de `templates/` (`git diff`).
2. Contrôler les points suivants, par gravité.

| Gravité | Catégorie | Points |
| :-- | :-- | :-- |
| Bloquant | Sécurité | `\|raw` sur donnée utilisateur ; URL construite depuis une donnée utilisateur ; formulaire sans jeton CSRF ; `include` dynamique non fiable |
| Important | Performance | requête Doctrine déclenchée par un getter de relation ; boucle sur une collection non paginée |
| Important | Accessibilité | image sans `alt` ; champ sans `label` ; titres sautés ; tableau sans `th` ni `scope` |
| Important | Architecture | calcul ou formatage complexe dans la vue ; HTML dupliqué entre templates |
| Suggestion | Bonnes pratiques | URL en dur au lieu de `path()` ; chaîne sans `\|trans` ; `form_rest()` absent |

3. Pour chaque problème, donner la correction. Pour l'accessibilité, citer le critère WCAG en cause.

## Points d'arrêt

- Une correction demande une nouvelle Twig Extension ou un nouveau composant : le proposer, ne pas le créer seul.
- Accessibilité au niveau du site entier : renvoyer vers `/max:a11y`.

## Ce qu'il ne fait pas

- Ne modifie pas les templates sans demande explicite.
- Ne tranche pas la charte graphique.

## Annexe

Pour chaque problème : fichier et ligne, catégorie, gravité, code actuel, code corrigé. Un résumé en fin de rapport avec le nombre de problèmes par catégorie.
