# Node.js

```bash
ls package.json tsconfig.json 2>/dev/null
```

Lire `## core`, puis la section de la nature (tableau : `<max>/stacks/detect.md`). Ce fichier couvre le langage et TypeScript. Un framework Node (Express, NestJS, Next.js…) a sa propre ressource, lue en plus.

---

## core

- Signaux : `package.json` ; `tsconfig.json` pour TypeScript.
- Gestionnaire et lockfile : `npm ci`, `pnpm install --frozen-lockfile` ou `yarn install --immutable` en CI.
- Version de Node fixée (`engines`, `.nvmrc` ou `.node-version`) et identique entre CI et production.
- Modules : `"type": "module"` ou CommonJS, selon le projet ; ne pas mélanger sans raison.
- TypeScript : `strict: true`, `tsc --noEmit` dans le contrôle.
- Secrets lus dans l'environnement ; `.env` jamais versionné.

---

## dev

- `async`/`await` avec gestion d'erreur ; aucune promesse sans `await` ni `.catch`.
- Modules natifs préfixés par `node:` (`node:fs`, `node:path`).
- Délais d'attente explicites : `AbortSignal.timeout(ms)` sur les appels `fetch`.
- Fusion d'objets venant de l'extérieur : pas de `merge` récursif naïf (pollution de prototype).
- `JSON.parse` dans un `try` quand l'entrée n'est pas fiable.

---

## review

- Promesse non gérée, `async` sans `await` dans une boucle.
- `child_process.exec` avec une chaîne construite à partir d'une entrée.
- `eval`, `new Function` ou `vm` sur une donnée externe.
- `Object.assign` ou fusion récursive sur `req.body`.
- `any` sur les données d'une API externe, sans validation à la frontière.

---

## security

- Audit des dépendances : `npm audit --omit=dev` ou l'équivalent du gestionnaire.
- `--ignore-scripts` sur une installation de dépendances non vérifiées ; vérifier avant que les modules natifs ne cassent.
- Secrets jamais dans le code, les logs ni les messages d'erreur.
- Dépendances de développement séparées des dépendances de production.

---

## test

- `node --test` (runner intégré), ou Jest ou Vitest si le projet les utilise.
- `vitest` ou `jest` lancés par `npm test`, pas directement.
- Pas de réseau dans les tests unitaires.

---

## deploy

- `npm ci --omit=dev` pour l'image de production.
- Version de Node identique à celle du `engines`.
- Configuration par variables d'environnement, lues au démarrage et validées.
