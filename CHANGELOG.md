# Changelog

All notable changes to the Agentic Coding Framework are recorded here.

## [0.2.0] – Unreleased

### Breaking

- **OKF-style knowledge base:** Moved `acf-project/{ubiquitous-language,adr,architecture}` into `acf-project/kb/{language,decisions,architecture}` with Obsidian-compatible YAML frontmatter, `[[wikilinks]]`, and a generated `INDEX.md` Map of Content. Run `sh acf/scripts/migrate-v0.2.sh` to migrate v0.1.0 projects (see `acf/MIGRATING.md`).
- **Permission-gated rules:** Replaced hard `Never change` blocks with `Ask before changing` (agent explains what and why, waits for explicit permission, then proceeds).

### Added

- **5-minute onboarding:** `acf/START_HERE.md`, streamlined `README.md`, and `acf/skills/bootstrap.md` for existing brownfield codebases.
- **Greenfield vs brownfield & `--minimal` profiles:** Selectable in `install.sh` (`--profile greenfield|brownfield`, `--minimal` to omit `acf/guide/`) so projects only scaffold what they need.
- **Interactive installer & auto-wiring:** `install.sh` now fills `acf-project/ACF_CHARTER.md` interactively and automatically wires existing `CLAUDE.md`, `.github/copilot-instructions.md`, and `.windsurfrules` to `AGENTS.md`.
- **Slimmer `AGENTS.md` & separate coding rules:** Moved detailed coding rules to `acf/rules/coding.md` and project rules to `acf-project/CODING_STANDARDS.md`.
- **Proactive session maintenance:** `acf/skills/session-sync.md` automatically checks during/after every session if language, ADRs, C1/C2 views, or metrics need updating and asks for approval or triggers `probe`.
- **OKF knowledge base indexer & raw ingestion:** `acf/scripts/kb-index.sh` regenerates `acf-project/kb/INDEX.md`, validates `[[wikilinks]]`, lists `unconfirmed` / `Proposed` items and pending `kb/raw/` files; `acf/skills/kb-ingest.md` ingests raw docs/transcripts from `acf-project/kb/raw/` into structured KB notes with evidence.
- **Automated metrics from PRs & CI:** Machine-readable `<!-- acf-metrics ... -->` block in PR descriptions + `acf/scripts/collect-metrics.sh` + `acf-metrics.yml`.
- **Per-ticket cost tracking & budget limits:** Budget section in `build-ticket.md` and `ACF_CHARTER.md` (75% warning, 100% hard stop) + `collect-metrics.sh --check-budget`.
- **Ready-to-use pipelines (CI, local-only & webhooks):** Drop-in GitHub Actions workflows (`acf-pr-checks.yml`, `acf-blind-review.yml`, `acf-metrics.yml`), standalone local-only pipeline (`acf/scripts/local-pipeline.sh` + `collect-metrics.sh --local`), and webhook dispatcher (`handle-webhook.sh`).
- **Model evaluation, worktree benchmarks & production scorer:** `acf/skills/model-eval.md`, `acf/scripts/eval-model.sh` (isolated `git worktree` at `base_commit` + config-ref comparison), `eval-case.md`, `model-transition.md`, and LLM-as-a-judge rubric `acf/scorers/session-score.md`.
- **Conditional semantic gates:** Skip Blueprint for small single-container changes; pause for human signoff before DB schema, public API, or auth rule changes.
- **Big teams, multi-repo, and frontend:** `acf/guide/09-scale-and-teams.md`, `acf/skills/parallel-work.md`, `acf/templates/repos.md`, `acf/rules/frontend.md`, and `acf/skills/frontend-build.md`.
- **Migration guide & script:** `acf/MIGRATING.md` and `acf/scripts/migrate-v0.2.sh`.

### Changed

- Updated `build-from-spec.md`, `blind-review.md`, `pr-description.md`, `probe.md`, `decision-record.md`, `architecture-view.md`, and `examples/ci/CODEOWNERS` for v0.2.0 KB paths, budgets, session-sync, and permission-gated edits.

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
