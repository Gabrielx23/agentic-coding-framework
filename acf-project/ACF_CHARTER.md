# ACF charter

## Project profile
- **Project:** [project-name]
- **Profile:** greenfield | brownfield
- **Repository mode:** single-repo | multi-repo (see `acf-project/repos.md`)
- **Pipeline mode:** ci | local-only | both (`acf/scripts/local-pipeline.sh`)

## Models

| Role | Model | Version |
| --- | --- | --- |
| Build | [name] | [version] |
| Blind review | [name] | [version] |

Upgrade models only via `acf/skills/model-eval.md` + `acf/templates/model-transition.md`.

## Default ticket budgets (optional, for API-metered runners)
Leave `unmetered` when using subscription tools (Claude Code, Cursor, agy, Copilot).

| Job type | Max tokens | Max cost (USD) | Warn / Stop |
| --- | --- | --- | --- |
| Build / Frontend | unmetered | unmetered | - |
| Probe / Define | unmetered | unmetered | - |
| Blind review | unmetered | unmetered | - |

## Conditional gates (when to pause or skip)
- **Skip Blueprint:** single-container change, < 100 LOC, no new terms or ADRs.
- **Trigger `probe`:** any unconfirmed domain term or conflicting business rule.
- **Human signoff gate before build:** DB schema migration, public API contract change, auth/security rule change, or breaking change.
- **Ask before changing:** `acf/`, root `AGENTS.md`, `ACF_CHARTER.md`, `evaluation-set/`, `blueprints/`, `retrospectives/`, CI config, dependency manifests, lock files.

## Job catalogue (autonomy starts at level 1)
- `bootstrap` (brownfield) · `probe` · `decision-record` · `architecture-view` · `build-from-spec` · `frontend-build` · `blind-review` · `session-sync`

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
