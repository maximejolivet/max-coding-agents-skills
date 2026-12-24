---
name: php-ci
description: "Écrit ou audite le pipeline CI d'un projet PHP ou Symfony (GitHub Actions ou GitLab CI) : tests, PHPStan, PHP-CS-Fixer, audit de sécurité des dépendances. À utiliser quand Maxime demande une CI PHP ou un audit de pipeline. Sous-skill de /max:php."
---

# Pipeline CI PHP et Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lancer `sh "<max>/stacks/detect.sh"` et relever la plateforme CI, la version de PHP et les services (base, Redis, RabbitMQ).
3. Lire `.github/workflows/` ou `.gitlab-ci.yml` s'ils existent : suivre les conventions déjà en place.

## Étapes

1. Mettre en place PHP à la version de `composer.json` ou de la production, avec extensions et cache Composer.
2. Ajouter les contrôles qualité : `vendor/bin/php-cs-fixer fix --dry-run --diff`, `vendor/bin/phpstan analyse`, lint Twig, YAML et conteneur.
3. Ajouter les tests PHPUnit avec les services réels et la base de test (migrations et fixtures).
4. Ajouter `composer audit --locked`.
5. Garder les jobs indépendants en parallèle, et `fail-fast` activé.
6. Vérifier le fichier : relire la syntaxe, puis le lancer si Maxime accepte un push.

Pour un audit d'un pipeline existant, vérifier dans cet ordre : cache Composer, jobs parallèles, services CI, version de PHP identique à la production, actions épinglées.

## Points d'arrêt

- Pipeline existant à remplacer : présenter le diff et attendre l'accord.
- Secrets nécessaires : les nommer, ne jamais les écrire dans le fichier.

## Ce qu'il ne fait pas

- Ne déclenche pas de run ni de déploiement.
- N'écrit pas de valeur de secret.

## Annexe

Le fichier de workflow complet, prêt à commiter, et la liste des secrets et variables à créer côté plateforme.
