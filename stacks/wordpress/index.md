# WordPress

```bash
grep -E 'wp-config.php|wp-content' -l . 2>/dev/null | head -1
```

Lire `## core`, puis la section de la nature (tableau : `<max>/stacks/detect.md`). Le code du projet vit dans `wp-content/plugins/` et `wp-content/themes/`. Ne jamais modifier le cœur de WordPress.

---

## core

- Signaux : `wp-config.php`, dossier `wp-content/`, `wpackagist` dans `composer.json`.
- Préfixer toutes les fonctions, classes, options et hooks du plugin ou du thème.
- Scripts et styles via `wp_enqueue_script` et `wp_enqueue_style`, jamais en balise en dur.
- Requêtes SQL : `$wpdb->prepare()` pour toute valeur variable.
- Commandes : `wp` (WP-CLI), `wp-env` pour un environnement local, `phpcs --standard=WordPress`.

---

## dev

- Hooks : `add_action` et `add_filter`, avec une priorité explicite si l'ordre compte.
- Options : `get_option` et `update_option` avec `autoload` à `false` pour les grosses valeurs.
- Requêtes de contenu : `WP_Query` ou `get_posts`, pas de SQL direct si l'API suffit.
- Routes REST : `register_rest_route` avec `permission_callback` obligatoire.
- Transitions de contenu avec `wp_insert_post` ou `wp_update_post` ; vérifier `is_wp_error`.

Vérifier : `phpcs --standard=WordPress`, PHPUnit avec la suite de tests WordPress, tests de bout en bout.

---

## review

- `$_POST`, `$_GET` ou `$_REQUEST` lus sans `sanitize_*` ni `wp_unslash`.
- Sortie HTML sans `esc_html`, `esc_attr` ou `esc_url`.
- Action de formulaire ou AJAX sans nonce (`check_admin_referer`, `wp_verify_nonce`).
- Action sensible sans `current_user_can` : un nonce ne remplace pas une capacité.
- `$wpdb->query` avec une variable non préparée.

---

## security

- Nonces pour chaque action d'écriture, capacités pour chaque action privilégiée.
- Téléversements : `wp_handle_upload` avec contrôle du type MIME, jamais l'extension seule.
- Requêtes HTTP sortantes : `wp_remote_get` avec un `timeout` court.
- Secrets (clés, identifiants de base) dans `wp-config.php` ou l'environnement, jamais dans le dépôt.
- Plugins et thèmes : suivre les mises à jour et retirer ce qui n'est plus maintenu.

---

## test

- PHPUnit avec `WP_UnitTestCase` (suite de tests WordPress).
- WP-CLI pour créer des données de test.
- Playwright ou Cypress pour les parcours front et admin.

---

## deploy

- Sauvegarder la base avant toute migration.
- URL changées avec `wp search-replace`, en mode `--dry-run` d'abord.
- Identifiants de base et clés via l'environnement ; `wp-config.php` sans valeur en dur dans le dépôt.
