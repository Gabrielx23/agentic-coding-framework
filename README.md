# Agentic Coding Framework (ACF)

**Guardrails, blueprints, and verification for reliable agent-written code.**

Coding agents write code very quickly. Speed alone does not give value. When an agent receives a vague task, it produces a large diff that nobody can trust. The team then spends more time on repair than the agent saved.

The Agentic Coding Framework (ACF) changes this result. It treats an agent like a fast new team member who needs a clear structure. The agent gets precise work and strict guardrails. Agents draft language, decisions, and architecture views with evidence. People keep three responsibilities: the strategy, confirmation of meaning and decisions, and the final approval.

![Framework map](assets/framework-map.png)

## The main principle

**Guardrails first. Throughput second.**

Guardrails are all mechanisms that keep quality high: a shared ubiquitous language, written decisions, automated checks, independent review, and human approval. Throughput is all that lets work continue without a person present: triggers, schedules, sandboxes, and parallel agents.

If you increase throughput before the guardrails operate, you only produce defects more quickly. If you install the guardrails first, you can increase throughput safely.

## The ACF cycle

All work in the framework goes through the same five stages:

| Stage | Question | Main output |
| --- | --- | --- |
| 1. Define | Do people and agents use the same words and decisions? | Agent-drafted language, decision records, C1/C2 views (people confirm meaning and approve) |
| 2. Blueprint | Is the work small and clear enough for one agent session? | A blueprint and ready tickets |
| 3. Build | Did the agent implement exactly the ticket? | A pull request |
| 4. Verify | Is the change correct, safe, and in agreement with the guardrails? | Check results, blind review, human decision |
| 5. Learn | Which one improvement prevents the next error? | A new rule, check, or template |

The Learn stage is the source of long-term value. Each cycle makes the guardrails stronger. Thus, the next cycle needs less human attention.

## 5-minute start

You do **not** need to read the full guide before starting. Read [`acf/START_HERE.md`](acf/START_HERE.md) for the one-page cheat sheet.

### 1. Install into your project

Run this in the root of your project:

```bash
curl -fsSL https://raw.githubusercontent.com/Gabrielx23/agentic-coding-framework/main/install.sh | sh
```

The installer:
- Installs or upgrades `acf/` (framework files).
- Creates missing parts of `acf-project/` (never overwrites your project files).
- Walks you through filling `acf-project/ACF_CHARTER.md` (profile: **greenfield** or **brownfield**, models, per-ticket budget).
- Auto-detects and wires `AGENTS.md` to existing tool files (`CLAUDE.md`, `.github/copilot-instructions.md`, `.cursor/rules`) so it works out of the box.

Options: `--ref v0.2.0` (pin a version), `--profile greenfield|brownfield`, `--full` (also install `acf/guide/`, CI pipelines, webhooks, scorers, evals; default is lean Core), `--dir <path>`, `--dry-run`, `--yes`.

To read the script before you run it:

```bash
curl -fsSL https://raw.githubusercontent.com/Gabrielx23/agentic-coding-framework/main/install.sh -o install.sh
less install.sh
sh install.sh
```

### 2. Start working immediately

- **Brownfield (existing repo):** Tell your agent: *"Run `acf/skills/bootstrap.md` on `<active module>`."* It scans the code, fills `CODING_STANDARDS.md`, and drafts your first C1/C2 views and domain terms.
- **Greenfield (new repo):** Tell your agent: *"Run `acf/skills/probe.md` on `<core domain term>`,"* then build your first ticket with `acf/skills/build-from-spec.md` (or `frontend-build.md` for UI).
- **Automatic upkeep:** You don't have to remind the agent to maintain `acf-project/`. After every session, `acf/skills/session-sync.md` checks whether terms, ADRs, C1/C2 views, or metrics changed and drafts updates or triggers `probe`.
- **Permission-gated edits:** Instead of hard blocks, agents ask before editing protected files (`acf/`, `AGENTS.md`, `ACF_CHARTER.md`, CI, lock files) and proceed once you approve.

## Contents

- **[Start here (5-minute cheat sheet)](acf/START_HERE.md)** — start here first
- [Migration guide (v0.1.0 → v0.2.0)](acf/MIGRATING.md)
- [Part 0 – Key terms](acf/guide/00-key-terms.md): every term with a definition and an example
- [Part 1 – Set up](acf/guide/01-set-up.md): the agent environment and the guardrail files
- [Part 2 – Shared meaning](acf/guide/02-shared-meaning.md): ubiquitous language, probe sessions, decision records, C1/C2 views
- [Part 3 – Blueprints](acf/guide/03-blueprints.md): plan work that is larger than one session
- [Part 4 – Verification](acf/guide/04-verification.md): automated checks, blind review, human approval
- [Part 5 – Code shape](acf/guide/05-code-shape.md): code that agents can change safely
- [Part 6 – Learning loops](acf/guide/06-learning-loops.md): make types of error impossible
- [Part 7 – The pipeline](acf/guide/07-pipeline.md): minimum pipeline, threat model, metrics, autonomy levels
- [Part 8 – Case studies](acf/guide/08-case-studies.md): a legacy billing service and a new subscription service
- [Part 9 – Scale, teams, and multi-repo](acf/guide/09-scale-and-teams.md): big teams, merge conflicts, multi-repo, frontend, model transitions

Filled samples: [examples/billing-service](examples/billing-service/), [examples/subscription-service](examples/subscription-service/), [examples/ci](examples/ci/), [examples/before-after-metrics.md](examples/before-after-metrics.md).

## Directory layout

In a project that uses ACF, the files look like this:

```
project-root/
├── AGENTS.md                 # slim non-negotiable rules + pointer + overrides
├── acf/                      # framework only — replace on upgrade
│   ├── AGENTS.md
│   ├── START_HERE.md         # 5-minute quick start
│   ├── MIGRATING.md          # upgrade & migration guide
│   ├── NOTICE.md
│   ├── VERSION
│   ├── rules/                # coding & frontend rules (loaded on demand)
│   ├── skills/               # build, probe, blind-review, session-sync, etc.
│   ├── templates/            # tickets, KB notes, charter, evals
│   ├── scripts/              # zero-dep sh scripts (kb-index, metrics, budget, eval)
│   ├── pipelines/            # ready-to-use GitHub Actions & webhooks
│   └── guide/
├── acf-project/              # project-owned — never replace on upgrade
│   ├── ACF_CHARTER.md
│   ├── CODING_STANDARDS.md   # short project coding rules
│   ├── metrics.md            # auto-updated from PRs/CI
│   ├── kb/                   # Obsidian-compatible OKF knowledge base
│   │   ├── INDEX.md          # Map of Content (generated by kb-index.sh)
│   │   ├── raw/              # drop docs/transcripts here -> acf/skills/kb-ingest.md
│   │   ├── language/         # ubiquitous language notes
│   │   ├── decisions/        # ADRs
│   │   └── architecture/     # C1/C2 Mermaid views
│   ├── evaluation-set/
│   ├── blueprints/
│   └── retrospectives/
└── src/
```

Example file names in this diagram are examples only. The shipped `acf-project/` skeleton starts empty (except charter, coding standards, KB index, and metrics starters). See [acf/START_HERE.md](acf/START_HERE.md).

## Upgrade

1. Read [CHANGELOG.md](CHANGELOG.md) and [acf/MIGRATING.md](acf/MIGRATING.md).
2. Re-run `install.sh` (or replace `acf/` while keeping `acf/NOTICE.md`).
3. If upgrading from v0.1.0, run `sh acf/scripts/migrate-v0.2.sh` to move `acf-project/{ubiquitous-language,adr,architecture}` into `acf-project/kb/` with YAML frontmatter.
4. Compare root `AGENTS.md` with `AGENTS.acf-example.md` and merge updated rules while keeping your overrides.

## What needs tooling

ACF ships ready-to-use GitHub Actions workflows (`acf/pipelines/github-actions/`), webhook handlers (`acf/pipelines/webhooks/`), and portable shell scripts (`acf/scripts/`):

| Mechanism | Included in v0.2.0 | Guide |
| --- | --- | --- |
| PR & guardrail checks | `acf/pipelines/github-actions/acf-pr-checks.yml` | [Part 7](acf/guide/07-pipeline.md) |
| Blind review with a second model | `acf/pipelines/github-actions/acf-blind-review.yml` | [Part 4](acf/guide/04-verification.md) |
| Automated metrics from PRs/CI | `acf/pipelines/github-actions/acf-metrics.yml` + `collect-metrics.sh` | [Part 7](acf/guide/07-pipeline.md) |
| Per-ticket budget check | `acf/scripts/collect-metrics.sh --check-budget` | [Part 7](acf/guide/07-pipeline.md) |
| Knowledge base index & links | `acf/scripts/kb-index.sh` | [Part 2](acf/guide/02-shared-meaning.md) |
| Model evaluation harness | `acf/scripts/eval-model.sh` | [Part 9](acf/guide/09-scale-and-teams.md) |
| Webhook automation | `acf/pipelines/webhooks/handle-webhook.sh` | [Part 7](acf/guide/07-pipeline.md) |
| Permission-gated paths | [examples/ci/CODEOWNERS](examples/ci/CODEOWNERS) | [Part 7](acf/guide/07-pipeline.md) |

## Repository structure

```
├── AGENTS.md       root pointer + non-negotiable rules (copy into projects)
├── CHANGELOG.md
├── CONTRIBUTING.md
├── assets/         framework map
├── acf/            framework package (guide, skills, templates, NOTICE, VERSION)
├── acf-project/    project-owned skeleton (copy into projects; never replace on upgrade)
└── examples/       billing-service, subscription-service, ci
```

Skills for Define work: [probe](acf/skills/probe.md), [decision-record](acf/skills/decision-record.md), [architecture view](acf/skills/architecture-view.md).

Download the full guide as a PDF from the [latest release](https://github.com/Gabrielx23/agentic-coding-framework/releases/latest).

## Acknowledgements

ACF builds on established engineering practice: ubiquitous language and bounded contexts from Domain-Driven Design (Eric Evans), the C4 model (Simon Brown), Architecture Decision Records (Michael Nygard), deep modules (John Ousterhout), and characterisation tests and seams (Michael Feathers).

## License

© 2026 Gabriel Slawski.

This work is licensed under [CC BY 4.0](LICENSE). You can copy, adapt, and use it for any purpose, also commercially, if you give appropriate credit.

**How to give credit:** keep the author's name, link to this repository and to the license, and say if you made changes. For example:

> Based on the [Agentic Coding Framework](https://github.com/Gabrielx23/agentic-coding-framework) by Gabriel Slawski, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changes: …
