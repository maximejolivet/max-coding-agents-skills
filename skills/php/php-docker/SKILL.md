---
name: php-docker
description: "Écrit l'environnement Docker d'un projet PHP ou Symfony : PHP-FPM, Caddy ou Nginx, base de données, Redis, RabbitMQ, Mailpit. À utiliser quand Maxime veut conteneuriser un projet PHP. Sous-skill de /max:php."
---

# Environnement Docker PHP et Symfony

## Préalables

Racine de Max, notée `<max>` : lancer `(cd -P "<dossier de ce SKILL.md>/../../.." && pwd)`.

1. Lire `<max>/references/regles.md`, une fois par session.
2. Lire `<max>/stacks/symfony/index.md`, section `core`, si le projet est Symfony.
3. Relever les besoins dans `composer.json`, `.env` et `package.json` : version de PHP, `DATABASE_URL`, `REDIS_URL`, `MESSENGER_TRANSPORT_DSN` (amqp), `MAILER_DSN`.

## Étapes

1. Écrire le Dockerfile PHP-FPM à la version de `composer.json`, avec OPcache et Xdebug désactivable.
2. Ajouter le serveur web : Caddy par défaut, Nginx si le projet l'utilise.
3. Ajouter seulement les services que le projet réclame : base, Redis, RabbitMQ, Mailpit, Node.
4. Mettre un healthcheck sur chaque service et des volumes persistants pour la base.
5. Écrire `.dockerignore` : `vendor/`, `node_modules/`, `var/`, `.git/`.
6. Écrire un Makefile avec les commandes courantes.
7. Valider avec `docker compose config`, puis lancer `docker compose up` si Maxime accepte.

## Points d'arrêt

- Image de base non précisée : demander la version avant de l'écrire.
- Un port hôte déjà utilisé : le signaler, ne pas en choisir un au hasard.

## Ce qu'il ne fait pas

- Ne pousse aucune image.
- Ne met pas de secret dans les fichiers : les variables viennent de `.env.local` ou de l'environnement.

## Annexe

Les fichiers complets (`docker-compose.yml`, `Dockerfile`, `Makefile`, configuration du serveur web), avec leurs chemins.
