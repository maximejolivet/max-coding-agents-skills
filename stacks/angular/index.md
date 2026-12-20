# Angular

```bash
grep -E '"@angular/core"' package.json
```

Lire `## core`, puis la section de la nature (tableau : `<max>/stacks/detect.md`). Angular 19 ou plus récent : composants autonomes par défaut. Ne pas migrer un projet qui garde des `NgModule` sans demande.

---

## core

- Signaux : dépendance `@angular/core`, fichier `angular.json`.
- Contrôle de flux `@if`, `@for` (avec `track`), `@switch`. Pas de `*ngIf` ni `*ngFor` dans le nouveau code.
- Injection par `inject()` ou par constructeur, selon ce que le projet utilise déjà.
- Commandes : `ng serve`, `ng build`, `ng test`, `ng lint` si `@angular-eslint` est installé.

---

## dev

- État local en signaux : `signal`, `computed`, `effect`. `effect` pour les effets de bord seulement.
- Entrées et sorties en `input()` et `output()`. `ChangeDetectionStrategy.OnPush` sur les composants.
- Abonnements RxJS : `async` dans le gabarit, ou `takeUntilDestroyed()`. Pas de `subscribe` sans désabonnement.
- Routes chargées paresseusement : `loadComponent` et `loadChildren`.
- Appels HTTP dans un service, jamais dans le composant. Intercepteurs pour l'en-tête d'auth.

Vérifier : `ng build` avec `strict: true` dans `tsconfig.json`, `ng lint`, tests.

---

## review

- `subscribe` imbriqués, abonnement jamais libéré.
- Signal écrit dans un `computed`, ou `effect` qui se déclenche lui-même.
- `any` sur les réponses HTTP.
- `[innerHTML]` avec un contenu non assaini, `bypassSecurityTrust*`.
- `@for` sans `track`, ou `*ngFor` sans `trackBy` sur une liste qui change souvent.
- Logique métier dans le composant au lieu du service.

---

## security

- Angular échappe les interpolations. Le danger vient de `innerHTML`, des URL dynamiques (`href` en `javascript:`) et de `bypassSecurityTrust*`.
- `environment.ts` part dans le bundle : aucun secret.
- Session en cookie `HttpOnly` si le backend le permet, pas dans `localStorage`.
- Audit du lockfile avec le gestionnaire du projet.

---

## test

- `ng test` : Karma et Jasmine, ou Vitest selon la configuration du projet.
- `TestBed` avec `provideHttpClient` et `provideHttpClientTesting` pour les appels HTTP.
- Tester le rendu et les événements, pas les signaux internes.
- Playwright ou Cypress pour les parcours.

---

## deploy

- `ng build` produit `dist/`, servi par un serveur statique qui renvoie `index.html` pour les routes côté client.
- SSR avec `@angular/ssr` : déployer avec un serveur Node.
- Les valeurs de `environment` sont fixées au build.
