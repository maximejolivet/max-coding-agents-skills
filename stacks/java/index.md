# Java

```bash
ls pom.xml build.gradle build.gradle.kts 2>/dev/null
```

Lire `## core`, puis la section de la nature (tableau : `<max>/stacks/detect.md`). Ce fichier couvre le langage. Spring Boot a sa propre ressource, lue en plus.

---

## core

- Signaux : `pom.xml` (Maven), `build.gradle` ou `build.gradle.kts` (Gradle).
- Version du JDK fixée dans le build (`maven.compiler.release`, `toolchain` Gradle), pas seulement sur la machine.
- Wrapper du build versionné (`mvnw`, `gradlew`) : c'est lui qu'on lance.
- Commandes : `./mvnw -B verify` ou `./gradlew check`.
- Secrets lus dans l'environnement ou un gestionnaire de secrets, jamais dans le dépôt.

---

## dev

- Records pour les DTO immuables (Java 16 et plus).
- `try-with-resources` pour tout ce qui se ferme.
- `Optional` en retour de méthode, pas en champ ni en paramètre.
- Journalisation avec SLF4J, pas `System.out`.
- Collections immuables renvoyées (`List.copyOf`, `Collections.unmodifiableList`).

---

## review

- `catch (Exception e)` qui avale l'erreur sans la journaliser ni la relancer.
- Requête SQL par concaténation de chaînes.
- `equals` redéfini sans `hashCode`.
- Collection interne renvoyée modifiable.
- `ObjectInputStream` sur une donnée non fiable.
- `Runtime.exec` ou `ProcessBuilder` avec une entrée utilisateur.

---

## security

- Audit des dépendances : OWASP `dependency-check` (plugin Maven ou Gradle) ou équivalent.
- Désérialisation Java évitée sur les données externes.
- Secrets hors du code, jamais dans les logs.
- Mises à jour des dépendances suivies, pas seulement à la sortie d'une faille.

---

## test

- JUnit 5 et AssertJ ; Mockito avec parcimonie.
- Testcontainers pour base de données ou broker réels.
- Tests unitaires sans contexte Spring ni réseau.

---

## deploy

- Artefact produit par le build (`jar`, ou image de conteneur avec un JRE).
- Version du JRE identique entre build et exécution.
- Configuration par variables d'environnement.
