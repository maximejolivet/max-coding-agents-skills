# Architecture

Le plugin tient en trois couches. Une règle vit dans une seule couche ; les autres y renvoient.

```mermaid
flowchart TD
    U["Maxime<br/>/max:&lt;nom&gt;"] --> S

    subgraph Skills["Couche 1 : skills/&lt;nom&gt;/SKILL.md<br/>déroulé numéroté"]
        S["Skill"]
        R["references/regles.md<br/>règles communes"]
        S -->|"lit avant la 1re étape"| R
    end

    subgraph Agents["Couche 2 : agents/&lt;nom&gt;.md<br/>lecture seule, pas d'autre agent"]
        A["max:&lt;nom&gt;<br/>ex. correctness-reviewer,<br/>dependencies-auditor, docs-auditor"]
    end

    subgraph Stacks["Couche 3 : stacks/&lt;techno&gt;/index.md<br/>savoir de la techno"]
        D["stacks/detect.sh<br/>+ detect.md"]
        T["stacks/&lt;techno&gt;/index.md<br/>angular, django, drupal, express, fastapi, java, laravel, nestjs, nextjs, node, nuxt, python, react, spring-boot, symfony, vue, wordpress"]
        D --> T
    end

    S -->|"lecture seule, sur demande<br/>ou selon le skill"| A
    S -->|"détecte la stack"| D
    S -->|"charge le savoir"| T

    H["hooks/hooks.json"] --> G["scripts/guard-*.sh<br/>bloque push --force, push direct sur main,<br/>commit signé IA ou avec secret, installs machine,<br/>écriture de .env"]

    C["tests/check.sh<br/>cohérence du dépôt"] -.->|"vérifie"| S
    C -.->|"vérifie"| A
    C -.->|"vérifie"| T
```

- **Skill** : porte le déroulé. Sa première étape utile est une action.
- **Agent** : fait la lecture seule, sans lancer d'autre agent.
- **Stack** : apporte le savoir de la techno. Ajouter une techno ne touche que `stacks/detect.sh` et `stacks/<techno>/index.md`.
