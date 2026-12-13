# Part 9 – Teams, multi-repo, frontend, and model transitions

Practices for teams running ACF across multiple developers, repositories, or model upgrades.

---

## 1. Large teams and merge conflicts

When many engineers and agents edit the same repository, merge conflicts slow down delivery. Prevent them structurally rather than resolving them at merge time:

1. Declare a write scope per ticket. Every ticket in a Blueprint names the directories or containers it may change. Two active tickets should not overlap on the same files (especially barrel files, routers, or shared schemas).
2. Land contracts first. If several tickets share a new API type or event schema, merge the small contract PR first, then run the implementation tickets in parallel.
3. Keep shared ACF files conflict-free. Do not hand-edit `acf-project/metrics.md` in feature PRs; put `<!-- acf-metrics -->` in the PR body and let `acf-metrics.yml` update `metrics.md` on `main`. Keep one file per ADR (`ADR-XXX-slug.md`) and per bounded context (`kb/language/<context>.md`).
4. Use a merge queue and short-lived branches. Keep PRs small and merge daily.
5. Follow `acf/skills/parallel-work.md` during conflicts. An agent must never drop another PR's tests or guardrails during a rebase.

---

## 2. Multi-repo projects

When a product spans several repositories (for example `api`, `worker`, `web-app`, `mobile`):

1. Shared knowledge base: keep one central KB repository (mounted as a git submodule at `acf-project/kb/` or synced via CI) so every repo shares the same ubiquitous language, C1 diagram, and cross-service ADRs.
2. Repo manifest: maintain `acf-project/repos.md` (from `acf/templates/repos.md`) mapping each repo to its bounded contexts, C2 view, and owners.
3. Cross-repo links: use `[[repo:note]]` syntax (for example `[[billing-api:ADR-001-status-field]]`). `kb-index.sh` allows cross-repo links during single-repo checks.
4. One ticket, one repo: do not run uncoordinated edits across several repos in one session. Use a Blueprint that sequences producer PRs (APIs, events) before consumer PRs.

---

## 3. Frontend work

Frontend bugs often show up as visual regressions, broken keyboard access, duplicated styles, or leaked state.

- Read `acf/rules/frontend.md` and use `acf/skills/frontend-build.md`.
- Keep domain rules out of UI components. Reuse existing design tokens and shared primitives.
- List loading, empty, error, and responsive states in the ticket's Definition of Done.
- Include keyboard/a11y checks and desktop/mobile verification steps in the pull request.

---

## 4. Model transitions

Do not swap a Build or Blind-review model silently across the team. Follow `acf/skills/model-eval.md` and `acf/templates/model-transition.md`:

1. Offline eval: run `acf/scripts/eval-model.sh` comparing baseline vs candidate on `acf-project/evaluation-set/`.
2. Canary (5 tickets): keep autonomy at level 1 and blind review on a different model family. Track rework and cost in `metrics.md`.
3. Cutover with rollback trigger: update `ACF_CHARTER.md` with permission, and roll back if first-pass approval drops more than 15%, a review escape occurs, or cost exceeds budget.

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
