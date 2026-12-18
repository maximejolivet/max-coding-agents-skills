# NestJS

```bash
grep -E '"@nestjs/core"' package.json
```

Lire `## core`, puis la section de la nature (tableau : `<max>/stacks/detect.md`). La stack Node (`node`) et TypeScript s'appliquent aussi.

---

## core

- Signaux : dépendance `@nestjs/core`, fichier `nest-cli.json`.
- Une fonctionnalité par module : contrôleurs, services (`providers`), DTO.
- Injection par constructeur ; éviter `@Global()` sauf pour la configuration.
- Validation globale : `app.useGlobalPipes(new ValidationPipe({ whitelist: true, forbidNonWhitelisted: true }))`.
- Commandes : `nest build`, `nest start --watch`, `npm test`, `npm run lint`.

---

## dev

- DTO en classes avec `class-validator` ; `class-transformer` pour les conversions.
- Logique métier dans les services ; le contrôleur ne fait que lire la requête et appeler le service.
- Gardes (`CanActivate`) pour l'authentification et les rôles, pas de vérification dans chaque méthode.
- Erreurs métier en `HttpException` ou en exception dédiée, traitée par un filtre.
- Configuration par `@nestjs/config`, lue dans un service typé.

---

## review

- Route sans garde alors que ses voisines en ont une.
- `@Body() body: any` ou DTO sans décorateurs : `whitelist` ne retire rien.
- Requête construite par concaténation dans l'ORM ou le SQL brut.
- `forwardRef` ajouté pour masquer une dépendance circulaire au lieu de la supprimer.
- Entité ORM renvoyée directement par le contrôleur : des champs internes sortent.

---

## security

- `helmet` et CORS configuré explicitement.
- Limitation de débit avec `@nestjs/throttler` sur les routes d'authentification.
- Jetons et secrets lus par `ConfigService`, jamais écrits dans le code.
- Audit des dépendances : `npm audit --omit=dev`.

---

## test

- `@nestjs/testing` avec `Test.createTestingModule` pour les services et contrôleurs.
- Tests de bout en bout avec `supertest` sur `test/*.e2e-spec.ts`.
- Remplacer la base et les services externes par des doubles.

---

## deploy

- `node dist/main` après `nest build`.
- Configuration fournie par la plateforme, pas par un fichier `.env` dans l'image.
- Point de santé avec `@nestjs/terminus`.
