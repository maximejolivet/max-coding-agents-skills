# Drupal

```bash
grep -E '"drupal/core' composer.json
```

Lire `## core`, puis la section de la nature (tableau : `<max>/stacks/detect.md`). Le code du projet vit dans `web/modules/custom`, `web/themes/custom` ou `docroot/`. Ne jamais modifier le cœur ni `web/core`.

---

## core

- Signaux : `drupal/core` dans `composer.json`, `core/lib/Drupal.php`.
- Configuration exportée en YAML : `drush cex -y` et `drush cim -y`. Le dépôt est la source de vérité.
- Services déclarés dans `*.services.yml` ; injection par constructeur, éviter `\Drupal::service()` dans les classes.
- Permissions dans `*.permissions.yml`, routes dans `*.routing.yml` avec `_permission` ou `_custom_access`.
- Commandes : `drush cr` (reconstruire le cache), `drush updb -y` (mises à jour), `vendor/bin/phpunit`.

---

## dev

- Hooks dans `*.module`, ou hooks par attribut (`#[Hook]`) si Drupal 11.1 ou plus récent.
- Tableaux de rendu avec métadonnées de cache : `#cache` avec `tags`, `contexts` et `max-age`.
- Requêtes via l'API d'entités (`entityTypeManager`) ; pas de SQL brut sauf nécessité.
- Traductions avec `t()` ou `$this->t()`, arguments placeholders `@`, `:` ou `%`.
- Configuration métier dans l'API de configuration, jamais en dur.

Vérifier : `phpcs --standard=Drupal,DrupalPractice`, `phpstan` si configuré, tests.

---

## review

- Métadonnées de cache absentes : page figée pour un utilisateur ou une langue.
- Permission vérifiée dans le contrôleur seulement, pas dans la route.
- `|raw` dans Twig sur une donnée utilisateur, `Markup::create()` sur une chaîne non assainie.
- Accès à la base hors de l'API d'entités, requêtes concaténées.
- Modification de `web/core` ou d'un module contrib au lieu d'un hook ou d'un plugin.

---

## security

- Suivre les avis de sécurité (SA) publiés par la Drupal Security Team : ils ne passent pas toujours par Packagist.
- Twig échappe par défaut. `|raw` et `Xss::filterAdmin()` demandent une justification.
- Formulaires avec `FormInterface` : valider dans `validateForm()`, pas seulement côté client.
- Secrets dans `settings.php` lus depuis l'environnement, jamais dans le dépôt.
- Audit des dépendances : `composer audit --locked`.

---

## test

- PHPUnit : tests unitaires, `KernelTestBase` pour les services, `BrowserTestBase` pour les pages.
- Behat si le projet l'utilise.
- Fixtures de contenu dans le test, pas une base partagée.

---

## deploy

- Ordre de déploiement : `drush updb -y`, `drush cim -y`, `drush cr`.
- Sauvegarde de la base avant `updb`.
- Fichiers privés et `settings.php` hors du dépôt.
