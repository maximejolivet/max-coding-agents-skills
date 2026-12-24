---
name: php
description: "Choisit et lance le bon skill PHP ou Symfony parmi les 22 sous-skills de skills/php (tests, CRUD, migrations, revue, sécurité, upgrade, Docker, CI…). À utiliser quand une tâche touche du PHP ou Symfony sans sous-skill nommé, ou pour savoir lequel appeler. Invoquer /max:php."
argument-hint: "[tâche PHP ou Symfony]"
---

# Router une tâche PHP ou Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../.." && pwd)`.

1. Lancer `sh "<max>/stacks/detect.sh"` : la ligne `language	php` doit sortir. Sinon, le dire et s'arrêter.
2. Lire `<max>/references/regles.md`, une fois par session.

## Étapes

1. Lire la demande et la ranger dans un des cas du tableau ci-dessous.
2. Si un seul cas convient, lire `<max>/skills/php/<nom>/SKILL.md` et suivre ses étapes. Ne pas le relire si déjà lu dans la session.
3. Si deux cas convainquent, nommer les deux et demander lequel lancer.
4. Si aucun cas ne convient, dire que le skill PHP ne couvre pas la demande et proposer `/max:dev`.

Sous-skills disponibles :

| Sous-skill | Quand l'appeler |
| :-- | :-- |
| `api-doc` | Documenter un contrôleur API Symfony en attributs OpenAPI (NelmioApiDocBundle). |
| `api-platform` | Créer ou modifier une ressource API Platform : opérations, filtres, pagination, groupes, validations. |
| `php-ci` | Créer ou auditer un pipeline CI/CD PHP/Symfony (GitHub Actions, GitLab CI). |
| `command` | Créer une commande console Symfony. |
| `crud` | Scaffolder un CRUD complet : entité, repository, contrôleur, formulaire, templates, tests. |
| `php-debug` | Analyser une erreur, une stacktrace ou un comportement inattendu. |
| `deprecations` | Repérer le code obsolète PHP ou Symfony et proposer les remplacements. |
| `php-docker` | Créer un environnement Docker : PHP-FPM, Nginx ou Caddy, base de données. |
| `dto` | Créer des DTOs readonly avec validation et mapping depuis ou vers les entités. |
| `fixtures` | Générer des fixtures Alice ou Faker pour les tests fonctionnels. |
| `messenger` | Vérifier la configuration Symfony Messenger : transports, routages, handlers, retries. |
| `migration` | Analyser ou sécuriser une migration Doctrine : perte de données, up/down, zero-downtime. |
| `onboard` | Écrire un guide d'onboarding technique du projet. |
| `php-performance` | Auditer les performances : N+1, hydratation Doctrine, caches, requêtes lentes. |
| `phpstan` | Corriger les erreurs PHPStan sans `@phpstan-ignore` ni baisse de niveau. |
| `plan` | Planifier une feature ou un ticket : fichiers, ordre, risques. |
| `php-refactor` | Refactorer en respectant la séparation Domain, Application, Infrastructure. |
| `php-review` | Revoir le diff git staged ou un fichier : architecture, sécurité, tests, PSR-12. |
| `php-security` | Auditer la sécurité d'un périmètre selon l'OWASP Top 10. |
| `php-test` | Générer des tests PHPUnit pour une classe ou un fichier. |
| `twig` | Auditer un template Twig : accessibilité, performance, sécurité. |
| `upgrade` | Préparer une montée de version PHP ou Symfony : deprecations, breaking changes, plan. |

## Points d'arrêt

- Le projet n'est pas PHP ou Symfony : le dire et s'arrêter.
- Le sous-skill demande une action destructive ou hors périmètre : attendre l'accord de Maxime.

## Ce qu'il ne fait pas

- Ne pas exécuter le sous-skill à la place de l'utilisateur sans l'avoir annoncé.
- Ne pas recopier le contenu des sous-skills : les lire au besoin.
