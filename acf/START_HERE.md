# Start here

Short reference for daily work. Open chapters in `acf/guide/` only when you need more detail.

## 1. Pick a profile

| Profile | Start with | Skip until later |
| --- | --- | --- |
| Greenfield (new repo) | `ACF_CHARTER.md`, `CODING_STANDARDS.md`, run `acf/skills/kickoff.md`, then `build-from-spec` and `blind-review` | `evaluation-set/`, `retrospectives/`, multi-repo manifest |
| Brownfield (existing repo) | `ACF_CHARTER.md`, run `acf/skills/bootstrap.md` on one active area, draft its C2 view and language, then `build-from-spec` and `blind-review` | Documenting the entire repo up front; adopt one bounded context at a time |

## 2. Common tasks

| Task | Prompt or command |
| --- | --- |
| First-time setup or reconfigure ACF later | "Run `acf/skills/configure.md`." |
| Start a new project or plan a new feature | "Run `acf/skills/kickoff.md`." |
| Set up ACF on an existing repo | "Run `acf/skills/bootstrap.md` on `<folder or service>`." |
| Ingest docs or transcripts into the KB | Drop files into `acf-project/kb/raw/` and run `acf/skills/kb-ingest.md`. |
| Clarify a business term or rule | "Run `acf/skills/probe.md` on `<term>`." |
| Record an architecture decision | "Run `acf/skills/decision-record.md` for `<decision>`." |
| Draw or update C1/C2 diagrams | "Run `acf/skills/architecture-view.md`." |
| Implement a small fix (< 100 lines) | Write a 3-line micro-ticket (`acf/templates/build-ticket.md`) and run `acf/skills/build-from-spec.md`. |
| Implement a standard ticket | "Implement `<ticket>` using `acf/skills/build-from-spec.md`." |
| Implement a UI ticket | "Implement `<ticket>` using `acf/skills/frontend-build.md`." |
| Review a pull request | In a fresh session with a different model: "Run `acf/skills/blind-review.md` on PR `#123`." |
| Clear context and continue in a fresh session | "Run `acf/skills/handoff.md`" (saves prompt to `acf-project/handoffs/`, auto-deleted when used). |
| Run a multi-ticket Blueprint with subagents | "Run `acf/skills/supervisor.md` on `<blueprint>`" (auto-selected when harness supports subagents). |
| Test a new model before switching `(--full)` | "Run `acf/skills/model-eval.md` comparing `<candidate>` vs `<current>`." |
| Coordinate parallel work `(--full)` | "Follow `acf/skills/parallel-work.md` for this blueprint." |

## 3. Daily loop

Define (probe, ADR, C2) -> Blueprint (small ready tickets) -> Build -> Blind review -> Sync KB and metrics.

- After each session, `acf/skills/session-sync.md` checks whether terms, ADRs, C1/C2 views, `kb/raw/`, or metrics need updates.
- Agents ask before editing `acf/`, `AGENTS.md`, `ACF_CHARTER.md`, CI config, or lock files.
- When a metered runner is used, agents warn at 75% of the ticket budget and stop at 100%.

## 4. Automation (optional)

- Local pipeline (no CI): `sh acf/scripts/local-pipeline.sh --install-hook`
- CI pipelines and webhooks (installed with `--full`): see `acf/pipelines/README.md`.
- Knowledge base index: `sh acf/scripts/kb-index.sh`
- Metrics: collected from merged pull requests by `acf-metrics.yml`, or offline via `acf/scripts/collect-metrics.sh --local`.

## 5. Guide chapters `(--full)`

Installed when you run `install.sh --full` (also browsable in the upstream repo):

| Topic | Chapter |
| --- | --- |
| Key terms | [00-key-terms.md](guide/00-key-terms.md) |
| Set up | [01-set-up.md](guide/01-set-up.md) |
| Ubiquitous language, ADRs, C4 | [02-shared-meaning.md](guide/02-shared-meaning.md) |
| Blueprints and tickets | [03-blueprints.md](guide/03-blueprints.md) |
| Blind review and mutation testing | [04-verification.md](guide/04-verification.md) |
| Deep modules and seams | [05-code-shape.md](guide/05-code-shape.md) |
| Learning loops | [06-learning-loops.md](guide/06-learning-loops.md) |
| Pipelines, threat model, metrics | [07-pipeline.md](guide/07-pipeline.md) |
| Teams, multi-repo, frontend, models | [09-scale-and-teams.md](guide/09-scale-and-teams.md) |

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
