# Changelog

All notable changes to the Agentic Coding Framework are recorded here.

## [0.2.4] – 2026-12-24

### Added

- `acf/skills/supervisor.md` (included in Core): automatic Direct vs. Supervisor mode selection and subagent-to-supervisor handoff chaining using `acf-project/handoffs/` and role-matched models from `ACF_CHARTER.md`.
- `acf-project/tickets/`: unified directory for build tickets and spike tickets (`spike-<slug>.md`).

### Changed

- Updated `acf/skills/handoff.md` and `acf/AGENTS.md`: always save `acf-project/handoffs/<slug>.md` when a handoff is requested (never dump a copy-paste prompt in chat), pick the exact model from `ACF_CHARTER.md`, simplify the interactive reply to `/clear` + paste (removing the 4-CLI list), and support returning handoff paths to a supervisor.
- Replaced dedicated `acf-project/spikes/` with `acf-project/tickets/` (`spike-<slug>.md`).

## [0.2.3] – 2026-12-22

### Added

- `acf/skills/handoff.md` and `acf-project/handoffs/`: suggests starting a fresh session at natural handoff points, saves a short follow-up prompt when requested, and deletes the file automatically once the new session reads it.
- `acf-project/spikes/`: dedicated directory for technical spikes and exploratory research, paired with an explicit rule in `AGENTS.md` and `acf/AGENTS.md` not to create ad-hoc `docs/`, `notes/`, or `specs/` folders outside `acf-project/`.

### Changed

- Added immediate inline KB triggers directly in always-loaded `AGENTS.md` and `acf/AGENTS.md` (and reinforced in `build-from-spec.md`, `frontend-build.md`, and `blind-review.md`) so concept, approach, or architecture changes draft language updates, `Proposed` ADRs, or C2 updates in the same turn instead of waiting for end of session.

## [0.2.2] – 2026-12-14

### Added

- `acf/skills/kickoff.md` (included in Core): one-question-at-a-time grilling session ("What do you want to build?") to reach mutual understanding and produce a Blueprint and/or ready tickets.

### Changed

- Rewrote `acf/skills/configure.md` as a strict one-question-at-a-time wizard (never dumps a wall of questions; supports "defaults for the rest").
- Updated `install.sh` and `README.md` with verified, copy-pasteable CLI commands for Claude Code (`claude`), Antigravity (`agy -i`), Codex (`codex`), and Cursor Agent CLI (`agent`).

## [0.2.1] – 2026-12-14

### Added

- Idempotent `acf/skills/configure.md` skill (included in Core) for first-time setup and later reconfiguration (local pipeline `local-checks.sh`, Git `pre-push` hook, CI workflows, CODEOWNERS, multi-repo, models, and budgets).

### Changed

- Simplified `install.sh` to zero-prompt on fresh install and hand off configuration to `acf/skills/configure.md`.
- Defaulted ticket budgets in `ACF_CHARTER.md` to `unmetered` for subscription tools (Claude Code, Cursor, agy, Copilot), keeping USD budgets optional for API-metered runners.
- Updated `acf/AGENTS.md`, `acf/START_HERE.md`, and `README.md` to make `configure.md` the main setup entry point.

## [0.2.0] – 2026-12-13

### Breaking

- Knowledge base layout: moved `acf-project/{ubiquitous-language,adr,architecture}` into `acf-project/kb/{language,decisions,architecture}` with YAML frontmatter, `[[wikilinks]]`, and a generated `INDEX.md`. Run `sh acf/scripts/migrate-v0.2.sh` to migrate v0.1.0 projects (see `acf/MIGRATING.md`).
- Permission-gated rules: replaced hard `Never change` blocks with `Ask before changing`.

### Added

- Short reference `acf/START_HERE.md`, brownfield `acf/skills/bootstrap.md`, and 3-line micro-ticket format in `acf/templates/build-ticket.md`.
- Greenfield and brownfield profiles plus Core (default) vs `--full` install in `install.sh`.
- Interactive `acf-project/ACF_CHARTER.md` setup and automatic pointer wiring for `CLAUDE.md`, `GEMINI.md`, `.github/copilot-instructions.md`, `.windsurfrules`, `.cursorrules`, and `.cursor/rules/acf.mdc` in `install.sh`.
- Separate coding rules (`acf/rules/coding.md`, `acf-project/CODING_STANDARDS.md`) with Deep modules, Locality of Behaviour, KISS, and YAGNI principles, reducing `AGENTS.md` + `acf/AGENTS.md` to 59 lines total.
- Session upkeep skill `acf/skills/session-sync.md` to check `kb/raw/`, terms, ADRs, C1/C2 views, and metrics during or after each session.
- Knowledge base indexer `acf/scripts/kb-index.sh` and raw ingestion inbox `acf-project/kb/raw/` + `acf/skills/kb-ingest.md`.
- Automated PR metrics (`<!-- acf-metrics ... -->`), offline metrics (`collect-metrics.sh --local`), and optional per-ticket budgets (`collect-metrics.sh --check-budget`, `unmetered` for interactive sessions, `--strict` for metered CI).
- GitHub Actions workflows (`acf-pr-checks.yml`, `acf-blind-review.yml`, `acf-metrics.yml`), local-only pipeline (`acf/scripts/local-pipeline.sh` with `--install-hook`), and webhook handler (`acf/pipelines/webhooks/handle-webhook.sh`).
- Model evaluation and transition workflow (`acf/skills/model-eval.md`, `acf/scripts/eval-model.sh` with isolated `git worktree` at `base_commit`, `eval-case.md`, `model-transition.md`) and session scorer (`acf/scorers/session-score.md`).
- Conditional gates in `ACF_CHARTER.md` and `acf/AGENTS.md`.
- Large-team, multi-repo, and frontend guidance (`acf/guide/09-scale-and-teams.md`, `acf/skills/parallel-work.md`, `acf/templates/repos.md`, `acf/rules/frontend.md`, `acf/skills/frontend-build.md`).
- Migration guide `acf/MIGRATING.md`, migration script `acf/scripts/migrate-v0.2.sh`, C2 drift check `examples/ci/check-c2-drift.sh`, boundary linter snippets `examples/ci/README.md`, and `examples/before-after-metrics.md`.

### Changed

- Updated `build-from-spec.md`, `blind-review.md`, `pr-description.md`, `probe.md`, `decision-record.md`, `architecture-view.md`, `examples/ci/CODEOWNERS`, `examples/billing-service/`, `examples/subscription-service/`, and `acf/guide/00`–`08` for the v0.2.0 layout and rules.

## [0.1.0] – 2026-11-02

### Breaking

- Split drop-in layout: `acf/` is framework-only; project data lives in `acf-project/`.
- Path renames for language files, decision records, architecture views, charter, and metrics.

### Added

- `acf/VERSION`, `acf/NOTICE.md`, root `CHANGELOG.md`, `CONTRIBUTING.md`.
- Skill and template indexes in `acf/AGENTS.md`.
- Root `AGENTS.md` non-negotiable rules for tools that load only the root file.
- Evidence, `unconfirmed`, `Proposed` ADR, and Approver rules for Define drafts.
- Examples under `examples/billing-service/` and `examples/subscription-service/`.
- Minimal `examples/ci/CODEOWNERS`.

### Changed

- Agents draft language, decision records, and C1/C2 views; people must confirm meaning and decisions.
- Tagline unified as "agent-written code".
