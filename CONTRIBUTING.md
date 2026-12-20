# Modifier Max

```bash
git clone git@github.com:maximejolivet/max-coding-agents-skills.git && cd max-coding-agents-skills
sh tests/check.sh
claude --plugin-dir "$PWD"      # puis /reload-plugins après chaque édition
```

Aucun build, aucune dépendance. Il faut Claude Code et la CLI `gh`.

## Flux

1. `/max:switch feat/<slug>` : branche depuis `main` à jour.
2. Modifier, puis `sh tests/check.sh`.
3. `/max:commit` : `type(scope): emoji description`, en anglais.
4. `/max:versioning` : +0.0.1.
5. `/max:review`, puis `/max:pull-request` : PR en Draft vers `main`.

Après le merge : `/max:switch delete`.

## Quel fichier pour quelle tâche

| Tâche | Fichiers | À mettre à jour aussi |
| :-- | :-- | :-- |
| Nouveau skill | `skills/<nom>/SKILL.md` | README, `description` de `marketplace.json`, tableau des natures de `stacks/detect.md` s'il charge une stack, `tests/scenarios.md` |
| Nouvel agent | `agents/<nom>.md`, le skill qui le lance | `docs/AGENTS.md`, README |
| Nouvelle techno | `stacks/detect.sh`, `stacks/<techno>/index.md` | Tableau « Indices » de `stacks/detect.md` ; aucun skill |
| Règle commune à tous les skills | `references/regles.md` | `tests/scenarios.md`, groupe A |
| Nouvelle version | `/max:versioning` | Rien d'autre |

Formats : [docs/skill-anatomy.md](docs/skill-anatomy.md) pour un skill, [docs/AGENTS.md](docs/AGENTS.md) pour un agent, [stacks/detect.md](stacks/detect.md) pour une stack.

## Nommage

| Élément | Forme | Exemple |
| :-- | :-- | :-- |
| Skill | Dossier en minuscules, nom court en anglais, commande `/max:<nom>` | `pr-review` |
| Agent | Fichier en minuscules, suffixe de rôle : `-reviewer` relit un diff, `-auditor` audite un domaine, `-surveyor` explore le code. Aucun n'écrit. | `docs-auditor` |
| Stack | Id = nom officiel en minuscules, sans point ni espace ; tiret seulement si le nom en contient un | `nextjs`, `spring-boot` |
| Document | Minuscules, kebab-case | `docs/skill-anatomy.md`, `stacks/detect.md`, `stacks/vue/index.md` |
| Fichier racine ou nom imposé | Majuscules | `README.md`, `LICENSE`, `CONTRIBUTING.md`, `CLAUDE.md`, `SKILL.md`, `docs/AGENTS.md` |
| Code, script, configuration | Minuscules, kebab-case | `stacks/detect.sh`, `scripts/guard-git.sh` |
| Libellé visible (section, label, nom de workflow) | Français | label `historique` |

Les identifiants (fichiers, skills, agents, stacks) sont en anglais. Exceptions : `docs/AGENTS.md` garde ses majuscules, comme le nom de la convention agents.md. Les agents restent en minuscules, car le nom du fichier est l'identifiant `max:<nom>`.

Une skill et une stack peuvent porter le même nom (`nuxt`, `react`, `symfony`) : ce sont deux objets sans lien.

## Vérifier

- `sh tests/check.sh` : frontmatter, références, versions, détection de stack. Il tourne aussi en CI à chaque PR.
- `tests/scenarios.md` : à rejouer dans une vraie session quand le comportement d'un skill ou d'un agent change. `check.sh` ne voit pas ce qu'un skill fait.
- L'agent `max:docs-auditor`, sur demande : écarts entre la documentation et le dépôt.

## Erreurs courantes

| Symptôme | Correction |
| :-- | :-- |
| Un skill transverse nomme une techno | Déplacer ce contenu dans `stacks/` |
| La même règle dans un skill et dans un agent | La garder dans une seule couche, renvoyer depuis l'autre |
| `check.sh` échoue sur un skill non déclaré | Le citer `/max:<nom>` dans le README et `marketplace.json` |
| Le skill ne se déclenche pas | Sa `description` ne dit pas quand l'utiliser |
| Des chevrons dans une `description` | Les retirer : ils s'affichent `&lt;` et `&gt;` |
