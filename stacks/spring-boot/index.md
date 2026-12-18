# Spring Boot

```bash
grep -l 'spring-boot' pom.xml build.gradle build.gradle.kts 2>/dev/null
```

Lire `## core`, puis la section de la nature (tableau : `<max>/stacks/detect.md`). La stack Java (`java`) s'applique aussi.

---

## core

- Signaux : `spring-boot` dans `pom.xml`, `build.gradle` ou `build.gradle.kts`.
- Injection par constructeur ; pas d'`@Autowired` sur les champs.
- Configuration dans `application.yml` ; secrets via l'environnement, profils pour les variantes.
- Configuration typée par `@ConfigurationProperties`, validée avec `@Validated`.
- Commandes : `./mvnw verify` ou `./gradlew check`, `./mvnw spring-boot:run`.

---

## dev

- Logique métier dans les services, transactions `@Transactional` sur les services, pas sur les contrôleurs.
- DTO en `record`, validés avec `@Valid` sur le paramètre du contrôleur.
- Erreurs HTTP par `@ControllerAdvice` et `ProblemDetail` (Spring 6).
- Requêtes JPA ciblées : projections ou `JOIN FETCH` quand une liste est lue.

---

## review

- `@Transactional` sur une méthode privée ou appelée depuis la même classe : le proxy ne s'applique pas.
- Chargement paresseux déclenché dans le contrôleur ou la vue ; `spring.jpa.open-in-view` laissé à `true` sans raison.
- Entité JPA renvoyée directement par le contrôleur : des champs internes sortent.
- `spring.jpa.hibernate.ddl-auto=update` ou `create` hors environnement de test.
- Route sans contrôle d'accès alors que les voisines en ont un.

---

## security

- Spring Security : CSRF désactivé seulement pour une API sans session, avec la raison écrite.
- Endpoints Actuator limités : `management.endpoints.web.exposure.include` jamais à `*` en production.
- Mots de passe encodés avec `PasswordEncoder` (BCrypt ou Argon2), jamais en clair.
- Audit des dépendances : OWASP `dependency-check` ou équivalent.

---

## test

- Tests de tranche (`@WebMvcTest`, `@DataJpaTest`) plutôt que `@SpringBootTest` complet quand c'est suffisant.
- Testcontainers pour la base réelle.
- JUnit 5 et AssertJ.

---

## deploy

- Jar exécutable, ou image construite par `spring-boot:build-image` ou une couche en couches.
- Sondes de santé : `management.endpoint.health.probes.enabled`, sur `/actuator/health`.
- Arrêt progressif : `server.shutdown=graceful`.
