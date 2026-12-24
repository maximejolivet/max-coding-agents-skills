<div align="center">


<a href="https://github.com/maximejolivet"><img src="https://wsrv.nl/?url=github.com/maximejolivet.png&w=160&h=160&fit=cover&mask=circle" alt="maximejolivet" width="80" height="80" align="middle"></a>
&nbsp;&nbsp;<img src="https://www.maxime.bzh/logo-max-ia-plugin.png" alt="Max logo" height="80" align="middle">

<br>

# Max

**Specialised skills for AI coding agents: build, review, test, ship and secure an application, from the first line of code to production.**

[![Claude Code](https://img.shields.io/badge/Claude%20Code-plugin-D97757?logo=anthropic&logoColor=white)](https://claude.com/claude-code)
[![Listed on ClaudePluginHub](https://www.claudepluginhub.com/badge/maximejolivet-max)](https://www.claudepluginhub.com/plugins/maximejolivet-max?ref=badge)
[![Version](https://img.shields.io/badge/version-1.0.28-lightgrey)](.claude-plugin/plugin.json)
[![Licence MIT](https://img.shields.io/badge/licence-MIT-green)](LICENSE)
[![Check](https://img.shields.io/github/actions/workflow/status/maximejolivet/max-coding-agents-skills/check.yml?label=check)](https://github.com/maximejolivet/max-coding-agents-skills/actions/workflows/check.yml)
[![Last commit](https://img.shields.io/github/last-commit/maximejolivet/max-coding-agents-skills)](https://github.com/maximejolivet/max-coding-agents-skills/commits/main)
[![Stars](https://img.shields.io/github/stars/maximejolivet/max-coding-agents-skills?style=flat)](https://github.com/maximejolivet/max-coding-agents-skills/stargazers)

![GitHub](https://img.shields.io/badge/GitHub-181717?logo=github&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-2088FF?logo=githubactions&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?logo=kubernetes&logoColor=white)
![Symfony](https://img.shields.io/badge/Symfony-000000?logo=symfony&logoColor=white)
![Nuxt](https://img.shields.io/badge/Nuxt-00DC82?logo=nuxt&logoColor=white)
![React](https://img.shields.io/badge/React-61DAFB?logo=react&logoColor=black)

</div>

# English

## About

Max is a [Claude Code](https://claude.com/claude-code) plugin for projects hosted on GitHub. It bundles 38 skills, 9 read-only sub-agents and the rules of 17 technologies. The 38 skills include `/max:php`, which routes to 23 PHP sub-skills under `skills/php/`.

- **A complete cycle.** Each step has its own skill and hands over to the next, from development to the pull request.
- **Fits the project.** Max detects the stack and applies the repository's conventions before its own defaults.
- **Parallel reviews.** On a large diff, sub-agents review correctness, security, standards and the front end.
- **Cautious by default.** Pull requests open as Drafts, reviews are posted only with approval, the cluster stays read-only.
- **Verified.** No check is declared as passed unless it actually ran.

<div align="center">

<img src="docs/architecture.svg" alt="Overview of the Max v1.0.28 plugin: Claude Code loads the skills, sub-agents and hooks; the skills detect the stack; tests/check.sh verifies the repository" width="900">

</div>

## Install

Install the [`gh`](https://cli.github.com) CLI and sign in with `gh auth login`. The GitHub skills depend on it.

### Claude Code

```bash
/plugin marketplace add maximejolivet/max-coding-agents-skills
/plugin install max@max
```

Type `/max:` to list the skills, then run `/max:explain` on a repository you want to discover.

To update:

```bash
/plugin marketplace update max
/plugin install max@max
```

### Codex

Clone the repository, then link each skill into the personal folder read by [Codex](https://learn.chatgpt.com/docs/build-skills):

```bash
git clone https://github.com/maximejolivet/max-coding-agents-skills.git ~/max-coding-agents-skills
mkdir -p ~/.agents/skills
for skill in ~/max-coding-agents-skills/skills/*/; do ln -sfn "${skill%/}" ~/.agents/skills/; done
```

Restart Codex, then type `/skills` to list them or `$explain` to run one.

To update, run `git -C ~/max-coding-agents-skills pull`, then run the `for` loop again if new skills have arrived.

Max is built for Claude Code and has not yet been validated on Codex:

- The git guard is not active: `git push --force` and pushes to `main` are not blocked.
- The `max:<nom>` sub-agents are not installed: reviews run without delegation.

## Feature cycle

```text
/max:switch feat/my-topic    # creates the branch from the up-to-date default branch
/max:dev                     # reads the existing code, implements in small steps, verifies
/max:review                  # returns a verdict ranked by severity
/max:pull-request            # targeted commit, push, Draft PR
/max:switch delete           # deletes the branch after the merge
```

## Example: a PHP / Symfony project

Scenario: send invoices by email asynchronously in a fictional Symfony 7 billing application, `acme-billing`, hosted on GitHub. `/max:php` receives the request and picks the sub-skill; the other steps are Max's own.

```text
1. /max:switch feat/invoice-mailing         # branch from an up-to-date main
2. /max:php plan the async invoice mailing  # files, order, risks, validation before code
3. /max:dev                                 # implements in small steps, Symfony stack detected
4. /max:php check the Messenger config      # transports, routing, handler, retries
5. /max:php create the email DTO            # readonly DTO, validation, mapping from Invoice
6. /max:php add the reminder command        # dry-run, flush in batches of 100
7. /max:php review the migration            # send-state column, zero-downtime
8. /max:php fix PHPStan                     # no @phpstan-ignore, no lowering of the level
9. /max:php write the PHPUnit tests         # handler, error cases, sending failure
10. /max:php audit the security of the diff # personal data, access to invoices
11. /max:review                             # verdict ranked by severity, before the commit
12. /max:commit                             # message in the repository's format
13. /max:pull-request                       # targeted commit, push, Draft PR
14. /max:preprod                            # go or no-go: CI, tests, migrations, variables
```

Project commands the sub-skills run, to adapt to your `composer.json`:

1. `vendor/bin/phpunit`: tests, unit first, then functional.
2. `vendor/bin/phpstan analyse`: static analysis, zero errors.
3. `vendor/bin/php-cs-fixer fix --dry-run --diff`: PSR-12 style and Symfony rules.
4. `bin/console doctrine:migrations:diff`: generated migration; review it before `doctrine:migrations:migrate`.
5. `bin/console debug:container --deprecations`: deprecations to fix before a version upgrade.

For a version upgrade, `/max:php prepare the upgrade to Symfony 8` produces the ordered plan without changing anything before approval.

## The skills

### Develop

| Command            | Role                                                                                           |
| :----------------- | :--------------------------------------------------------------------------------------------- |
| `/max:dev`         | Develops in the detected stack, whatever it is, then hands over to review.                     |
| `/max:symfony`     | Develops in Symfony (6.4, 7.x, 8.x).                                                           |
| `/max:nuxt`        | Develops in Nuxt (3 and 4).                                                                    |
| `/max:react`       | Develops in React (18 and 19).                                                                 |
| `/max:php`         | Routes a PHP or Symfony task to the right one of the 22 sub-skills in `skills/php/`.           |
| `/max:debug`       | Finds the root cause of a bug: reproduction, hypotheses, bisect, regression test.              |
| `/max:maintenance` | Qualifies a corrective or evolutive request, frames the work and prepares the report.          |
| `/max:refactor`    | Refactors or migrates in reversible batches, each one verified.                                |
| `/max:migrate-db`  | Designs a reversible database migration, without long locks, with a rollback plan.             |
| `/max:explain`     | Explains an unknown repository, read-only: map, flows, commands, risk areas.                   |
| `/max:onboarding`  | Checks the commands in the documentation and writes a "working here" sheet.                    |
| `/max:stack-add`   | Adds a stack to Max's detection. Only applies in this repository.                              |

### Check

| Command          | Role                                                                                                   |
| :--------------- | :----------------------------------------------------------------------------------------------------- |
| `/max:review`    | Reviews a change before merge and gives the exact fix for each finding.                                |
| `/max:pr-review` | Reviews someone else's PR and prepares the review, posted with approval.                               |
| `/max:test`      | Writes, runs and diagnoses tests, with a TDD or BDD mode on request.                                   |
| `/max:security`  | Audits dependencies, Docker and GitHub Actions, ranked by real risk.                                   |
| `/max:perf`      | Optimises by measuring: real bottleneck, one change at a time, measured gain.                          |
| `/max:a11y`      | Audits and fixes accessibility against the RGAA and WCAG.                                              |
| `/max:seo`       | Audits technical SEO (tags, rendering, robots, sitemap, structured data) and fixes on a branch.        |
| `/max:secrets`   | Searches the tree and git history for secrets, never displaying their value.                           |
| `/max:env`       | Compares the variables read in the code with those declared, without displaying any value.            |
| `/max:deps`      | Updates dependencies in batches of increasing risk, one Draft PR per batch.                            |

### Git and GitHub

| Command             | Role                                                                                   |
| :------------------ | :------------------------------------------------------------------------------------- |
| `/max:switch`       | Switches, creates, deletes or cleans a branch without losing work.                     |
| `/max:commit`       | Writes the message in the repository's convention, otherwise in semantic format.       |
| `/max:pull-request` | Opens a Draft PR linked to the issue.                                                  |
| `/max:rebase`       | Updates a branch with a backup, `--force-with-lease` with approval.                    |
| `/max:issue`        | Writes or splits an issue with verifiable criteria, created with approval.             |
| `/max:release`      | Picks the version from the commits, writes the notes, tags and publishes with approval. |
| `/max:hotfix`       | Urgently fixes the deployed version, test first, then backport.                        |
| `/max:changelog`    | Keeps `CHANGELOG.md` up to date since the last tagged version, without duplicates.     |
| `/max:versioning`   | Bumps this plugin's version. Only applies in this repository.                          |

### Infrastructure and workflows

| Command               | Role                                                                                                                       |
| :-------------------- | :------------------------------------------------------------------------------------------------------------------------- |
| `/max:docker`         | Writes and reviews Dockerfile, Compose and Makefile.                                                                        |
| `/max:kubernetes`     | Writes and debugs manifests, Kustomize and Helm, read-only on the cluster by default.                                      |
| `/max:ci`             | Writes, speeds up and debugs GitHub Actions workflows.                                                                     |
| `/max:agent-workflow` | Designs an agentic workflow: breakdown, orchestration, verification, guardrails.                                           |
| `/max:preprod`        | Checks the production release (CI, tests, migrations, variables, rollback) and returns go or no-go. Deploys nothing.        |

### Max tooling

| Command       | Role                                                                                                         |
| :------------ | :----------------------------------------------------------------------------------------------------------- |
| `/max:hooks`  | Summarises the guard refusals (`refus.log`) and flags likely false positives. Read-only.                     |
| `/max:doctor` | Checks the tools, the `gh` authentication and the hook scripts. Installs nothing.                            |

## How it works

### Common rules

Every skill reads [`references/regles.md`](references/regles.md) before its first step.

- **The repository decides.** `CLAUDE.md`, `CONTRIBUTING.md`, the git history and the CI take precedence over Max's defaults.
- **Nothing leaks.** No client name, secret or real data in a commit, PR, issue or example.
- **Nothing irreversible without approval.** An approval covers one action, not the next.

When the repository says nothing, Max writes commits, PRs and issues in English, names branches `feat/<slug>` or `fix/<slug>`, and formats commits as `type(scope): emoji description`.

### Git guard

A `PreToolUse` hook refuses `git push --force`, `git push -f`, `git push --mirror` and any direct push to `main` or `master`. `--force-with-lease` stays allowed. It also refuses anything that throws away work: `git checkout -- <path>`, `git restore` without `--staged`, `git stash drop`, `git reflog expire`. Without `python3`, the hook lets everything through.

Other hooks: `guard-commit.sh` refuses an AI signature and a secret in a commit, then runs `tests/check.sh` in this repository; `guard-install.sh` refuses machine-wide installs without approval; `guard-write.sh` refuses to write `.env`, `*.pem`, `*.key`; `check-written.sh` checks the file just written; `session-status.sh` and `version-reminder.sh` report at session start and stop.

### Stack detection

`stacks/detect.sh` reads the project without running or installing anything. The skill then loads the useful sections of `stacks/<technology>/index.md`.

Symfony, Laravel, Django, Nuxt, Vue, React, Next.js, Angular, Drupal, WordPress, FastAPI, NestJS, Express, Spring Boot, as well as Python, Java and Node.js, have their own rules. Any other stack uses the defaults of its language. The procedure is in [`stacks/detect.md`](stacks/detect.md).

### Sub-agents

| Agent                  | Launched by                                                                                | Angle                                                          |
| :--------------------- | :----------------------------------------------------------------------------------------- | :------------------------------------------------------------- |
| `correctness-reviewer` | `/max:review`                                                                              | Covered request, root cause, edge cases, regressions.          |
| `security-reviewer`    | `/max:review`                                                                              | Application flaws in the diff.                                 |
| `standards-reviewer`   | `/max:review`                                                                              | Standards, performance, test coverage.                         |
| `frontend-reviewer`    | `/max:review`, if the diff touches the front end                                           | Hydration, reactivity, accessibility, bundle weight, SEO.      |
| `dependencies-auditor` | `/max:security`, `/max:deps`                                                               | Known dependency vulnerabilities.                              |
| `docker-auditor`       | `/max:security`, if Docker is present                                                      | Images, privileges, secrets, ports.                            |
| `actions-auditor`      | `/max:security`, if workflows exist                                                        | Pinning, permissions, triggers, injections.                    |
| `codebase-surveyor`    | `/max:dev`, `/max:debug`, `/max:maintenance`, `/max:refactor`, `/max:perf`, `/max:explain` | Exploration of a large project.                                |
| `docs-auditor`         | On request, in this repository                                                             | Gaps between the documentation and the code.                   |

## Repository structure

```text
max-coding-agents-skills/
├── .claude-plugin/
│   ├── marketplace.json           # declares the "max" marketplace and the "max" plugin
│   └── plugin.json                # plugin manifest (name, version)
├── .github/
│   ├── pull_request_template.md   # pull request description template
│   └── workflows/
│       ├── check.yml              # runs tests/check.sh on every PR
│       └── history.yml            # opens a history issue for each merged PR
├── agents/                        # read-only sub-agents
│   ├── correctness-reviewer.md    # /max:review: bugs, root cause, edge cases
│   ├── security-reviewer.md       # /max:review: application flaws in the diff
│   ├── standards-reviewer.md      # /max:review: standards, performance, test coverage
│   ├── frontend-reviewer.md       # /max:review: added if the diff touches the front end
│   ├── dependencies-auditor.md    # /max:security, /max:deps: lockfiles, advisories, Dependabot
│   ├── docker-auditor.md          # /max:security: images, privileges, secrets, ports
│   ├── actions-auditor.md         # /max:security: GitHub Actions workflows
│   ├── codebase-surveyor.md       # dev, debug, maintenance, refactor, perf, explain: large-project exploration
│   └── docs-auditor.md            # on request: gaps between documentation and code
├── commands/                      # empty for now
├── docs/
│   ├── AGENTS.md                  # sub-agents: when and how they run
│   ├── architecture.md            # diagram of the three layers: skills, agents, stacks
│   └── skill-anatomy.md           # anatomy of a skill (frontmatter, skeleton, rules)
├── hooks/
│   └── hooks.json                 # registers the hooks from scripts/ (git, commit, install, write, session, version)
├── references/
│   ├── regles.md                  # common rules, read by each skill before its first step
│   ├── core-web-vitals-checklist.md # Core Web Vitals checklist
│   └── rgaa-checklist.md          # RGAA checklist
├── scripts/
│   ├── guard-git.sh               # hook: blocks git push --force and direct pushes to main/master
│   ├── guard-commit.sh            # hook: refuses AI signatures and secrets in a commit, runs check.sh
│   ├── guard-install.sh           # hook: refuses machine-wide installs without approval
│   ├── guard-write.sh             # hook: refuses to write .env, *.pem, *.key
│   ├── check-written.sh           # PostToolUse hook: checks the file just written
│   ├── session-status.sh          # SessionStart hook: state of the tooling
│   ├── version-reminder.sh        # Stop hook: version-bump reminder
│   ├── reinstall-plugin.sh        # reinstalls the plugin locally
│   └── update-plugin.sh           # updates the plugin from the GitHub marketplace, without uninstalling it
├── skills/
│   ├── dev/SKILL.md               # development in the detected stack
│   ├── symfony/SKILL.md           # Symfony development
│   ├── php/SKILL.md               # router for the 22 PHP and Symfony sub-skills (skills/php/<name>/)
│   ├── nuxt/SKILL.md              # Nuxt development
│   ├── react/SKILL.md             # React development
│   ├── debug/SKILL.md             # debugging by root cause
│   ├── maintenance/SKILL.md       # corrective and evolutive maintenance
│   ├── refactor/SKILL.md          # refactoring and migration in batches
│   ├── migrate-db/SKILL.md        # safe database migrations
│   ├── explain/SKILL.md           # understanding an unknown repository, read-only
│   ├── review/SKILL.md            # review of a change before merge
│   ├── pr-review/SKILL.md         # review of someone else's PR
│   ├── test/SKILL.md              # writing, running and diagnosing tests
│   ├── security/SKILL.md          # audit of dependencies and infrastructure
│   ├── perf/SKILL.md              # measured optimisation, before/after
│   ├── a11y/SKILL.md              # accessibility, RGAA / WCAG
│   ├── switch/SKILL.md            # switching, creating and cleaning branches
│   ├── commit/SKILL.md            # commit messages
│   ├── pull-request/SKILL.md      # targeted commit, push, Draft PR
│   ├── rebase/SKILL.md            # rebase and conflicts, safely
│   ├── issue/SKILL.md             # writes or splits a GitHub issue
│   ├── release/SKILL.md           # version, notes, tag and GitHub Release, with approval
│   ├── hotfix/SKILL.md            # urgent fix on the production version
│   ├── versioning/SKILL.md        # bumps and aligns the plugin version
│   ├── docker/SKILL.md            # Dockerfile, Compose, Makefile
│   ├── kubernetes/SKILL.md        # manifests, Kustomize, Helm
│   ├── ci/SKILL.md                # GitHub Actions workflows
│   ├── agent-workflow/SKILL.md    # designing an agentic workflow
│   ├── deps/SKILL.md              # dependency updates in batches
│   ├── changelog/SKILL.md         # CHANGELOG.md since the last tagged version
│   ├── env/SKILL.md               # environment variables read, declared, missing
│   ├── secrets/SKILL.md           # secret search in the tree and history
│   ├── seo/SKILL.md               # technical SEO of a website
│   ├── onboarding/SKILL.md        # verified commands and a "working here" sheet
│   ├── preprod/SKILL.md           # pre-production check, without deploying
│   ├── hooks/SKILL.md             # summarises refus.log, flags false positives
│   ├── doctor/SKILL.md            # checks tools, gh auth and hook scripts
│   └── stack-add/SKILL.md         # adds a stack to Max's detection
├── stacks/                        # rules for each technology, loaded on demand
│   ├── detect.md                  # detection procedure and defaults per language
│   ├── detect.sh                  # detection script (read-only)
│   ├── angular/index.md
│   ├── django/index.md
│   ├── drupal/index.md
│   ├── express/index.md
│   ├── fastapi/index.md
│   ├── java/index.md
│   ├── laravel/index.md
│   ├── nestjs/index.md
│   ├── nextjs/index.md
│   ├── node/index.md
│   ├── nuxt/index.md
│   ├── python/index.md
│   ├── react/index.md
│   ├── spring-boot/index.md
│   ├── symfony/index.md
│   ├── vue/index.md
│   └── wordpress/index.md
├── tests/
│   ├── check.sh                   # plugin consistency check
│   └── scenarios.md               # manual test scenarios
├── CLAUDE.md                      # repository instructions for Claude Code
├── CONTRIBUTING.md                # contribution flow, files to edit and checks
├── LICENSE
├── README.md
└── renovate.json                  # Renovate configuration
```

## Contributing

Run `sh tests/check.sh` before each commit. The script also runs in CI on every PR.

- [CONTRIBUTING.md](CONTRIBUTING.md): contribution flow and files to edit.
- [Skill anatomy](docs/skill-anatomy.md): format and writing rules.
- [Sub-agents](docs/AGENTS.md): format and uses of an agent.
- [Manual scenarios](tests/scenarios.md): to replay when a skill's behaviour changes.

## Licence

[MIT](LICENSE) © 2026 Maxime

---

# Français

<div align="center">

**Des skills spécialisés pour agents de code IA : développer, relire, tester, livrer et sécuriser une application, de la première ligne de code à la production.**

</div>

## À propos

Max est un plugin [Claude Code](https://claude.com/claude-code) pour les projets hébergés sur GitHub. Il réunit 38 skills, 9 sous-agents en lecture seule et les règles de 17 technos. Les 38 skills incluent `/max:php`, qui route vers 23 sous-skills PHP sous `skills/php/`.

- **Un cycle complet.** Chaque étape a son skill et renvoie vers la suivante, du développement à la pull request.
- **Adapté au projet.** Max détecte la stack et applique les conventions du dépôt avant ses propres défauts.
- **Des relectures en parallèle.** Sur un gros diff, des sous-agents relisent la correction, la sécurité, les standards et le front.
- **Prudent par défaut.** PR en Draft, revue postée sur accord, cluster en lecture seule.
- **Vérifié.** Aucun contrôle n'est déclaré passé sans avoir tourné.

<div align="center">

<img src="docs/architecture.svg" alt="Vue d'ensemble du plugin Max v1.0.28 : Claude Code charge les skills, les sous-agents et les hooks ; les skills détectent la stack ; tests/check.sh vérifie le dépôt" width="900">

</div>

## Installer

Installe la CLI [`gh`](https://cli.github.com) et connecte-toi avec `gh auth login`. Les skills GitHub en dépendent.

### Claude Code

```bash
/plugin marketplace add maximejolivet/max-coding-agents-skills
/plugin install max@max
```

Tape `/max:` pour lister les skills, puis lance `/max:explain` sur un dépôt à découvrir.

Pour mettre à jour :

```bash
/plugin marketplace update max
/plugin install max@max
```

### Codex

Clone le dépôt, puis relie chaque skill au dossier personnel lu par [Codex](https://learn.chatgpt.com/docs/build-skills) :

```bash
git clone https://github.com/maximejolivet/max-coding-agents-skills.git ~/max-coding-agents-skills
mkdir -p ~/.agents/skills
for skill in ~/max-coding-agents-skills/skills/*/; do ln -sfn "${skill%/}" ~/.agents/skills/; done
```

Redémarre Codex, puis tape `/skills` pour les lister ou `$explain` pour en lancer un.

Pour mettre à jour, lance `git -C ~/max-coding-agents-skills pull`, puis relance la boucle `for` si de nouveaux skills sont arrivés.

Max est conçu pour Claude Code et n'a pas encore été validé sur Codex :

- Le garde-fou git n'est pas actif : `git push --force` et les push vers `main` ne sont pas bloqués.
- Les sous-agents `max:<nom>` ne sont pas installés : les relectures se font sans délégation.

## Cycle d'une fonctionnalité

```text
/max:switch feat/mon-sujet   # crée la branche depuis la branche par défaut à jour
/max:dev                     # lit l'existant, implémente par petits pas, vérifie
/max:review                  # rend un verdict classé par gravité
/max:pull-request            # commit ciblé, push, PR en Draft
/max:switch delete           # supprime la branche après le merge
```

## Exemple : un projet PHP / Symfony

Scénario : envoyer les factures par email de façon asynchrone dans une application de facturation Symfony 7 fictive, `acme-billing`, hébergée sur GitHub. `/max:php` reçoit la demande et choisit le sous-skill ; les autres étapes sont celles de Max.

```text
1. /max:switch feat/invoice-mailing         # branche depuis main à jour
2. /max:php plan l'envoi async des factures  # fichiers, ordre, risques, validation avant le code
3. /max:dev                                 # implémente par petits pas, stack Symfony détectée
4. /max:php vérifie la config Messenger     # transports, routages, handler, retries
5. /max:php crée le DTO de l'email          # DTO readonly, validation, mapping depuis Invoice
6. /max:php ajoute la commande de relance   # dry-run, flush par lots de 100
7. /max:php relis la migration              # colonne d'état de l'envoi, zero-downtime
8. /max:php corrige PHPStan                 # sans @phpstan-ignore ni baisse de niveau
9. /max:php écris les tests PHPUnit         # handler, cas d'erreur, échec d'envoi
10. /max:php audite la sécurité du diff     # données personnelles, accès aux factures
11. /max:review                             # verdict classé par gravité, avant le commit
12. /max:commit                             # message au format du dépôt
13. /max:pull-request                       # commit ciblé, push, PR en Draft
14. /max:preprod                            # go ou no-go : CI, tests, migrations, variables
```

Commandes du projet que les sous-skills lancent, à adapter à ton `composer.json` :

1. `vendor/bin/phpunit` : tests, unitaires puis fonctionnels.
2. `vendor/bin/phpstan analyse` : analyse statique, à zéro erreur.
3. `vendor/bin/php-cs-fixer fix --dry-run --diff` : style PSR-12 et règles Symfony.
4. `bin/console doctrine:migrations:diff` : migration générée ; la relire avant `doctrine:migrations:migrate`.
5. `bin/console debug:container --deprecations` : dépréciations à corriger avant une montée de version.

Pour une montée de version, `/max:php prépare la montée vers Symfony 8` produit le plan ordonné, sans rien modifier avant accord.

## Les skills

### Développer

| Commande           | Rôle                                                                                           |
| :----------------- | :--------------------------------------------------------------------------------------------- |
| `/max:dev`         | Développe dans la stack détectée, quelle qu'elle soit, puis renvoie vers la revue.             |
| `/max:symfony`     | Développe en Symfony (6.4, 7.x, 8.x).                                                          |
| `/max:nuxt`        | Développe en Nuxt (3 et 4).                                                                    |
| `/max:react`       | Développe en React (18 et 19).                                                                 |
| `/max:php`         | Route une tâche PHP ou Symfony vers le bon des 22 sous-skills de `skills/php/`.                |
| `/max:debug`       | Trouve la cause racine d'un bug : reproduction, hypothèses, bisect, test de non-régression.    |
| `/max:maintenance` | Qualifie une demande corrective ou évolutive, cadre l'intervention et prépare le compte rendu. |
| `/max:refactor`    | Refactorise ou migre par lots annulables, vérifiés un à un.                                    |
| `/max:migrate-db`  | Conçoit une migration de base réversible, sans verrou long, avec un plan de retour.            |
| `/max:explain`     | Explique un dépôt inconnu en lecture seule : carte, flux, commandes, zones à risque.           |
| `/max:onboarding`  | Vérifie les commandes de la documentation et rédige une fiche « travailler ici ».              |
| `/max:stack-add`   | Ajoute une stack à la détection de Max. Ne vaut que dans ce dépôt.                             |

### Vérifier

| Commande         | Rôle                                                                                                   |
| :--------------- | :----------------------------------------------------------------------------------------------------- |
| `/max:review`    | Relit un changement avant le merge et donne le correctif exact de chaque constat.                      |
| `/max:pr-review` | Relit la PR de quelqu'un d'autre et prépare la revue, postée sur accord.                               |
| `/max:test`      | Écrit, lance et diagnostique les tests, avec un mode TDD ou BDD sur demande.                           |
| `/max:security`  | Audite les dépendances, Docker et GitHub Actions, classés selon le risque réel.                        |
| `/max:perf`      | Optimise en mesurant : vrai goulot, un changement à la fois, gain chiffré.                             |
| `/max:a11y`      | Audite et corrige l'accessibilité selon le RGAA et les WCAG.                                           |
| `/max:seo`       | Audite le SEO technique (balises, rendu, robots, sitemap, données structurées) et corrige sur branche. |
| `/max:secrets`   | Cherche des secrets dans l'arbre et l'historique git, sans jamais afficher leur valeur.                |
| `/max:env`       | Compare les variables lues dans le code avec celles déclarées, sans afficher de valeur.                |
| `/max:deps`      | Met à jour les dépendances par lots de risque croissant, une PR en Draft par lot.                      |

### Git et GitHub

| Commande            | Rôle                                                                                 |
| :------------------ | :----------------------------------------------------------------------------------- |
| `/max:switch`       | Bascule, crée, supprime ou nettoie une branche sans perdre de travail.               |
| `/max:commit`       | Écrit le message dans la convention du dépôt, sinon au format sémantique.            |
| `/max:pull-request` | Ouvre une PR en Draft liée à l'issue.                                                |
| `/max:rebase`       | Met une branche à jour avec sauvegarde, `--force-with-lease` sur accord.             |
| `/max:issue`        | Rédige ou découpe une issue aux critères vérifiables, créée sur accord.              |
| `/max:release`      | Choisit la version d'après les commits, écrit les notes, tague et publie sur accord. |
| `/max:hotfix`       | Corrige en urgence la version déployée, test d'abord, puis backport.                 |
| `/max:changelog`    | Tient le `CHANGELOG.md` à jour depuis la dernière version taguée, sans doublon.      |
| `/max:versioning`   | Monte la version de ce plugin. Ne vaut que dans ce dépôt.                            |

### Infrastructure et workflows

| Commande              | Rôle                                                                                                                    |
| :-------------------- | :---------------------------------------------------------------------------------------------------------------------- |
| `/max:docker`         | Écrit et relit Dockerfile, Compose et Makefile.                                                                         |
| `/max:kubernetes`     | Écrit et débogue manifestes, Kustomize et Helm, en lecture seule sur le cluster par défaut.                             |
| `/max:ci`             | Écrit, accélère et débogue les workflows GitHub Actions.                                                                |
| `/max:agent-workflow` | Conçoit un workflow agentique : découpage, orchestration, vérification, garde-fous.                                     |
| `/max:preprod`        | Contrôle la mise en production (CI, tests, migrations, variables, retour arrière) et rend go ou no-go. Ne déploie rien. |

### Outillage de Max

| Commande      | Rôle                                                                                                 |
| :------------ | :--------------------------------------------------------------------------------------------------- |
| `/max:hooks`  | Résume les refus des garde-fous (`refus.log`) et signale les faux positifs probables. Lecture seule. |
| `/max:doctor` | Vérifie les outils, l'authentification `gh` et les scripts des hooks. N'installe rien.               |

## Fonctionnement

### Règles communes

Chaque skill lit [`references/regles.md`](references/regles.md) avant sa première étape.

- **Le dépôt décide.** `CLAUDE.md`, `CONTRIBUTING.md`, l'historique git et la CI passent avant les défauts de Max.
- **Rien ne fuit.** Aucun nom de client, secret ou donnée réelle dans un commit, une PR, une issue ou un exemple.
- **Rien d'irréversible sans accord.** Un accord vaut pour une action, pas pour la suivante.

Quand le dépôt ne dit rien, Max écrit commits, PR et issues en anglais, nomme les branches `feat/<slug>` ou `fix/<slug>` et formate les commits en `type(scope): emoji description`.

### Garde-fou git

Un hook `PreToolUse` refuse `git push --force`, `git push -f`, `git push --mirror` et tout push direct vers `main` ou `master`. `--force-with-lease` reste permis. Il refuse aussi ce qui jette du travail : `git checkout -- <chemin>`, `git restore` sans `--staged`, `git stash drop`, `git reflog expire`. Sans `python3`, le hook laisse tout passer.

Autres hooks : `guard-commit.sh` refuse une signature IA et un secret dans un commit, puis lance `tests/check.sh` dans ce dépôt ; `guard-install.sh` refuse les installations machine sans accord ; `guard-write.sh` refuse d'écrire `.env`, `*.pem`, `*.key` ; `check-written.sh` contrôle le fichier écrit ; `session-status.sh` et `version-reminder.sh` informent en début de session et à l'arrêt.

### Détection de la stack

`stacks/detect.sh` lit le projet sans rien exécuter ni installer. Le skill charge ensuite les sections utiles de `stacks/<techno>/index.md`.

Symfony, Laravel, Django, Nuxt, Vue, React, Next.js, Angular, Drupal, WordPress, FastAPI, NestJS, Express, Spring Boot, ainsi que Python, Java et Node.js ont leurs règles. Une autre stack passe par les valeurs par défaut de son langage. La procédure est dans [`stacks/detect.md`](stacks/detect.md).

### Sous-agents

| Agent                  | Lancé par                                                                                  | Angle                                                         |
| :--------------------- | :----------------------------------------------------------------------------------------- | :------------------------------------------------------------ |
| `correctness-reviewer` | `/max:review`                                                                              | Demande couverte, cause racine, cas limites, régressions.     |
| `security-reviewer`    | `/max:review`                                                                              | Failles applicatives dans le diff.                            |
| `standards-reviewer`   | `/max:review`                                                                              | Standards, performance, couverture de tests.                  |
| `frontend-reviewer`    | `/max:review`, si le diff touche du front                                                  | Hydratation, réactivité, accessibilité, poids du paquet, SEO. |
| `dependencies-auditor` | `/max:security`, `/max:deps`                                                               | Vulnérabilités connues des dépendances.                       |
| `docker-auditor`       | `/max:security`, si Docker est présent                                                     | Images, privilèges, secrets, ports.                           |
| `actions-auditor`      | `/max:security`, si des workflows existent                                                 | Épinglage, permissions, déclencheurs, injections.             |
| `codebase-surveyor`    | `/max:dev`, `/max:debug`, `/max:maintenance`, `/max:refactor`, `/max:perf`, `/max:explain` | Exploration d'un gros projet.                                 |
| `docs-auditor`         | Sur demande, dans ce dépôt                                                                 | Écarts entre la documentation et le code.                     |

## Structure du dépôt

```text
max-coding-agents-skills/
├── .claude-plugin/
│   ├── marketplace.json           # déclare le marketplace "max" et le plugin "max"
│   └── plugin.json                # manifeste du plugin (nom, version)
├── .github/
│   ├── pull_request_template.md   # modèle de description des pull requests
│   └── workflows/
│       ├── check.yml              # lance tests/check.sh à chaque PR
│       └── history.yml            # ouvre une issue d'historique à chaque PR fusionnée
├── agents/                        # sous-agents en lecture seule
│   ├── correctness-reviewer.md    # /max:review : bugs, cause racine, cas limites
│   ├── security-reviewer.md       # /max:review : failles applicatives dans le diff
│   ├── standards-reviewer.md      # /max:review : standards, performance, couverture de tests
│   ├── frontend-reviewer.md       # /max:review : ajouté si le diff touche du front
│   ├── dependencies-auditor.md    # /max:security, /max:deps : lockfiles, avis, Dependabot
│   ├── docker-auditor.md          # /max:security : images, privilèges, secrets, ports
│   ├── actions-auditor.md         # /max:security : workflows GitHub Actions
│   ├── codebase-surveyor.md       # dev, debug, maintenance, refactor, perf, explain : exploration d'un gros projet
│   └── docs-auditor.md            # sur demande : écarts entre la documentation et le code
├── commands/                      # vide pour l'instant
├── docs/
│   ├── AGENTS.md                  # les sous-agents, quand et comment ils sont lancés
│   ├── architecture.md            # schéma des trois couches : skills, agents, stacks
│   └── skill-anatomy.md           # anatomie d'un skill (frontmatter, squelette, règles)
├── hooks/
│   └── hooks.json                 # enregistre les hooks de scripts/ (git, commit, install, écriture, session, version)
├── references/
│   ├── regles.md                  # règles communes, lues par chaque skill avant sa première étape
│   ├── core-web-vitals-checklist.md # liste de contrôle Core Web Vitals
│   └── rgaa-checklist.md          # liste de contrôle RGAA
├── scripts/
│   ├── guard-git.sh               # hook : bloque git push --force et push direct vers main/master
│   ├── guard-commit.sh            # hook : refuse signature IA et secrets dans un commit, lance check.sh
│   ├── guard-install.sh           # hook : refuse les installations machine sans accord
│   ├── guard-write.sh             # hook : refuse d'écrire .env, *.pem, *.key
│   ├── check-written.sh           # hook PostToolUse : contrôle le fichier écrit
│   ├── session-status.sh          # hook SessionStart : état de l'outillage
│   ├── version-reminder.sh        # hook Stop : rappel d'incrément de version
│   ├── reinstall-plugin.sh        # réinstalle le plugin en local
│   └── update-plugin.sh           # met à jour le plugin depuis le marketplace GitHub, sans le désinstaller
├── skills/
│   ├── dev/SKILL.md               # développement dans la stack détectée
│   ├── symfony/SKILL.md           # développement Symfony
│   ├── php/SKILL.md               # routeur des 22 sous-skills PHP et Symfony (skills/php/<nom>/)
│   ├── nuxt/SKILL.md              # développement Nuxt
│   ├── react/SKILL.md             # développement React
│   ├── debug/SKILL.md             # débogage par la cause racine
│   ├── maintenance/SKILL.md       # maintenance corrective et évolutive
│   ├── refactor/SKILL.md          # refactoring et migration par lots
│   ├── migrate-db/SKILL.md        # migrations de base de données sûres
│   ├── explain/SKILL.md           # comprendre un dépôt inconnu, lecture seule
│   ├── review/SKILL.md            # revue d'un changement avant le merge
│   ├── pr-review/SKILL.md         # revue de la PR de quelqu'un d'autre
│   ├── test/SKILL.md              # écriture, lancement et diagnostic des tests
│   ├── security/SKILL.md          # audit des dépendances et de l'infrastructure
│   ├── perf/SKILL.md              # optimisation mesurée, avant/après
│   ├── a11y/SKILL.md              # accessibilité RGAA / WCAG
│   ├── switch/SKILL.md            # bascule, création et nettoyage de branches
│   ├── commit/SKILL.md            # messages de commit
│   ├── pull-request/SKILL.md      # commit ciblé, push, PR en Draft
│   ├── rebase/SKILL.md            # rebase et conflits en sécurité
│   ├── issue/SKILL.md             # rédige ou découpe une issue GitHub
│   ├── release/SKILL.md           # version, notes, tag et GitHub Release sur accord
│   ├── hotfix/SKILL.md            # correctif urgent sur la version en production
│   ├── versioning/SKILL.md        # incrémente et aligne la version du plugin
│   ├── docker/SKILL.md            # Dockerfile, Compose, Makefile
│   ├── kubernetes/SKILL.md        # manifestes, Kustomize, Helm
│   ├── ci/SKILL.md                # workflows GitHub Actions
│   ├── agent-workflow/SKILL.md    # conception d'un workflow agentique
│   ├── deps/SKILL.md              # mise à jour des dépendances par lots
│   ├── changelog/SKILL.md         # CHANGELOG.md depuis la dernière version taguée
│   ├── env/SKILL.md               # variables d'environnement lues, déclarées, manquantes
│   ├── secrets/SKILL.md           # recherche de secrets dans l'arbre et l'historique
│   ├── seo/SKILL.md               # SEO technique d'un site web
│   ├── onboarding/SKILL.md        # commandes vérifiées et fiche « travailler ici »
│   ├── preprod/SKILL.md           # contrôle avant mise en production, sans déployer
│   ├── hooks/SKILL.md             # résume refus.log, signale les faux positifs
│   ├── doctor/SKILL.md            # vérifie outils, auth gh et scripts des hooks
│   └── stack-add/SKILL.md         # ajoute une stack à la détection de Max
├── stacks/                        # règles de chaque techno, chargées à la demande
│   ├── detect.md                  # procédure de détection et valeurs par défaut par langage
│   ├── detect.sh                  # script de détection (lecture seule)
│   ├── angular/index.md
│   ├── django/index.md
│   ├── drupal/index.md
│   ├── express/index.md
│   ├── fastapi/index.md
│   ├── java/index.md
│   ├── laravel/index.md
│   ├── nestjs/index.md
│   ├── nextjs/index.md
│   ├── node/index.md
│   ├── nuxt/index.md
│   ├── python/index.md
│   ├── react/index.md
│   ├── spring-boot/index.md
│   ├── symfony/index.md
│   ├── vue/index.md
│   └── wordpress/index.md
├── tests/
│   ├── check.sh                   # contrôle de cohérence du plugin
│   └── scenarios.md               # scénarios de vérification manuelle
├── CLAUDE.md                      # instructions du dépôt pour Claude Code
├── CONTRIBUTING.md                # flux de contribution, fichiers à modifier et vérifications
├── LICENSE
├── README.md
└── renovate.json                  # configuration Renovate
```

## Contribuer

Lance `sh tests/check.sh` avant chaque commit. Le script tourne aussi en CI à chaque PR.

- [CONTRIBUTING.md](CONTRIBUTING.md) : flux de contribution et fichiers à modifier.
- [Anatomie d'un skill](docs/skill-anatomy.md) : format et règles d'écriture.
- [Sous-agents](docs/AGENTS.md) : format et usages d'un agent.
- [Scénarios manuels](tests/scenarios.md) : à rejouer quand le comportement d'un skill change.

## Licence

[MIT](LICENSE) © 2026 Maxime
