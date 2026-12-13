# Start here (5-minute guide)

You do **not** need to read the whole `acf/guide/` before starting. Use this page to get moving in 5 minutes; read individual guide chapters only when you hit that problem.

## 1. Pick your profile

Not every project needs every ACF artifact on day one.

| Profile | Start with | Skip until later |
| --- | --- | --- |
| **Greenfield** (new project) | `ACF_CHARTER.md`, `CODING_STANDARDS.md`, first `kb/language/` note, `build-from-spec`, `blind-review` | `evaluation-set/`, `retrospectives/`, multi-repo manifest, heavy ADRs |
| **Brownfield** (existing codebase) | `ACF_CHARTER.md`, run `acf/skills/bootstrap.md` on **one** active area, draft its C2 view + language, then `build-from-spec` + `blind-review` | Documenting the whole legacy repo up front — adopt one bounded context at a time |

## 2. What do you want to do right now?

| Goal | Tell your agent |
| --- | --- |
| Set up ACF on an existing repo | *"Run `acf/skills/bootstrap.md` on `<folder or service>`."* |
| Ingest docs or transcripts into the KB | Drop files into `acf-project/kb/raw/` and run `acf/skills/kb-ingest.md`. |
| Clarify a fuzzy business term or rule | *"Run `acf/skills/probe.md` on `<term>`."* |
| Record an architecture decision | *"Run `acf/skills/decision-record.md` for `<decision>`."* |
| Draw or update C1/C2 diagrams | *"Run `acf/skills/architecture-view.md`."* |
| Implement a small bugfix / tweak (< 100 LOC) | Write a 3-line **Micro-ticket** (`Goal` / `Done when` / `Out of scope` from `acf/templates/build-ticket.md`) and run `acf/skills/build-from-spec.md`. |
| Implement a ready ticket | *"Implement `<ticket>` using `acf/skills/build-from-spec.md`."* |
| Implement a UI / frontend ticket | *"Implement `<ticket>` using `acf/skills/frontend-build.md`."* |
| Review a PR independently | In a **fresh session** with a different model: *"Run `acf/skills/blind-review.md` on PR `#123`."* |
| Test a new model before switching | *"Run `acf/skills/model-eval.md` comparing `<candidate>` vs `<current>`."* |
| Coordinate parallel agents / big team | *"Follow `acf/skills/parallel-work.md` for this blueprint."* |

## 3. How the loop works

```
Define (probe / ADR / C2) → Blueprint (small ready tickets) → Build (within budget) → Blind review → Auto-sync KB & metrics
```

- **Proactive maintenance:** You do not have to remind the agent to update `acf-project/`. After every session, `acf/skills/session-sync.md` checks if terms, ADRs, C1/C2 views, or metrics changed and drafts updates or triggers `probe`.
- **Permission-gated edits:** Agents ask before changing `acf/`, `AGENTS.md`, `ACF_CHARTER.md`, CI config, or lock files. Once you approve, they proceed.
- **Per-ticket budget:** Every ticket has a token/cost limit (or falls back to `ACF_CHARTER.md`). Agents warn at 75% and stop at 100%.

## 4. Automation (optional — add when ready)

- **CI pipelines:** Copy workflows from `acf/pipelines/github-actions/` into `.github/workflows/`.
- **Webhooks & local pipeline:** See `acf/pipelines/README.md` (with `--full`) or run `sh acf/scripts/local-pipeline.sh` locally with zero CI.
- **Knowledge base index:** Run `sh acf/scripts/kb-index.sh` to refresh `acf-project/kb/INDEX.md` and check `[[wikilinks]]`.
- **Metrics:** Collected automatically from merged PRs via `acf-metrics.yml` / `acf/scripts/collect-metrics.sh`.

## 5. When to read the guide

| When you need… | Read |
| --- | --- |
| Definitions of ACF terms | [00-key-terms.md](guide/00-key-terms.md) |
| Deeper setup & tool wiring | [01-set-up.md](guide/01-set-up.md) |
| Ubiquitous language, ADRs, C4 | [02-shared-meaning.md](guide/02-shared-meaning.md) |
| Slicing big work into tickets | [03-blueprints.md](guide/03-blueprints.md) |
| Blind review & mutation testing | [04-verification.md](guide/04-verification.md) |
| Deep modules & seams | [05-code-shape.md](guide/05-code-shape.md) |
| Turning mistakes into guardrails | [06-learning-loops.md](guide/06-learning-loops.md) |
| Pipelines, threat model, metrics | [07-pipeline.md](guide/07-pipeline.md) |
| Big teams, merge conflicts, multi-repo | [09-scale-and-teams.md](guide/09-scale-and-teams.md) |

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
