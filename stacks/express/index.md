# Express

```bash
grep -E '"express"[[:space:]]*:' package.json
```

Lire `## core`, puis la section de la nature (tableau : `<max>/stacks/detect.md`). La stack Node (`node`) et TypeScript s'appliquent aussi.

---

## core

- Signaux : dépendance `express` dans `package.json`.
- Version lue dans le `package.json` : Express 5 gère les promesses rejetées par les gestionnaires ; Express 4 ne le fait pas, il faut un `try/catch` ou un enrobage.
- Ordre des middlewares : sécurité, parsing, routes, puis gestionnaire d'erreurs à quatre arguments en dernier.
- Routes groupées par `express.Router()`, une par domaine.
- Commandes : `npm test`, `npm start`, lint du projet.

---

## dev

- Corps de requête limité : `express.json({ limit: '100kb' })` ou la valeur du projet.
- Entrées validées avant usage avec `zod`, `joi` ou `express-validator`.
- Une seule réponse par requête : ne pas appeler `res.send` après `next(err)`.
- `app.set('trust proxy', ...)` réglé quand l'application est derrière un proxy.
- Gestionnaire d'erreurs central, qui ne renvoie jamais la pile en production.

---

## review

- Pas de gestionnaire d'erreurs : l'erreur part sous forme de page HTML avec la pile.
- `req.body` ou `req.query` utilisé sans validation.
- `res.redirect(req.query.url)` : redirection ouverte.
- `res.render` avec un nom de vue venant de l'utilisateur.
- Middleware d'authentification monté après les routes qu'il doit protéger.

---

## security

- `helmet` monté en premier ; `x-powered-by` désactivé.
- Limitation de débit avec `express-rate-limit` sur l'authentification.
- Cookies de session `httpOnly`, `secure` et `sameSite` explicites.
- Protection CSRF pour toute session basée sur cookie.
- Audit des dépendances : `npm audit --omit=dev`.

---

## test

- `supertest` pour les routes, en important l'application sans l'écouter sur un port fixe.
- Tests des erreurs : chemin invalide, corps invalide, absence d'autorisation.
- Base et services externes remplacés par des doubles.

---

## deploy

- `NODE_ENV=production` défini.
- Processus géré (plateforme, systemd, ou gestionnaire de processus) qui relance l'application.
- Arrêt propre sur `SIGTERM` : fermer le serveur et les connexions avant de quitter.
