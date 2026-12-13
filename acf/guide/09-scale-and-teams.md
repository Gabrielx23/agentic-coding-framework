# Part 9 – Scale, teams, multi-repo, frontend, and model transitions

This chapter covers the practices teams need once ACF moves beyond one developer and one service.

---

## 1. Big teams and merge conflicts

When 10 engineers and 10 agents work on the same repo, merge conflicts become the #1 throughput killer. Prevent them structurally rather than fighting them at merge time:

1. **Declare a Write scope per ticket.** Every ticket in a Blueprint names the exact directories/containers it may edit. Two active tickets must not overlap on the same files (especially shared barrel files, routers, or schema files).
2. **Land contracts first.** If three parallel tickets need a shared API type or event schema, merge the 30-line contract PR first, then run the three implementation tickets in parallel.
3. **Keep ACF files conflict-free.**
   - Never hand-edit `acf-project/metrics.md` inside feature PRs; put `<!-- acf-metrics -->` in the PR body and let `acf-metrics.yml` update `metrics.md` on `main`.
   - Use one file per ADR (`ADR-XXX-slug.md`) and per bounded context (`kb/language/<context>.md`).
   - Run `kb-index.sh` in CI or a merge queue if multiple PRs touch `kb/` simultaneously.
4. **Use a merge queue and short-lived branches.** Keep PRs small and merge daily.
5. **Follow the conflict protocol (`acf/skills/parallel-work.md`).** An agent must never silently discard another PR's tests or guardrails during a rebase.

---

## 2. Multi-repo projects

When a product spans multiple repositories (for example, `api`, `worker`, `web-app`, `mobile`):

1. **Shared knowledge base.** Keep one central KB repository (mounted as a git submodule at `acf-project/kb/` or synced via CI) so every repo shares the same ubiquitous language, C1 system diagram, and cross-service ADRs.
2. **Repo manifest.** Maintain `acf-project/repos.md` (from `acf/templates/repos.md`) mapping each repo to its bounded contexts, C2 view, and owners.
3. **Cross-repo links.** Use `[[repo:note]]` syntax (for example `[[billing-api:ADR-001-status-field]]`). `kb-index.sh` recognizes and permits cross-repo links.
4. **One ticket = one repo.** Never ask one agent session to make uncoordinated edits across 4 repos. Use a Blueprint that sequences producer PRs (API/events) before consumer PRs.

---

## 3. Frontend work

Frontend code fails differently from backend code: subtle visual regressions, inaccessible markup, duplicated styles, and state leaks.

- Load `acf/rules/frontend.md` and use `acf/skills/frontend-build.md`.
- Keep domain rules out of UI components; reuse design tokens and shared primitives.
- Require explicit loading, empty, error, and responsive states in every UI ticket's Definition of Done.
- Include keyboard/a11y checks and visual/Storybook/Playwright verification in the PR's **How to verify** section.

---

## 4. Controlled model transitions

Never swap a Build or Blind-review model silently across the team. Follow the 3-stage rollout in `acf/skills/model-eval.md` and `acf/templates/model-transition.md`:

1. **Offline eval:** Run `acf/scripts/eval-model.sh` comparing baseline vs candidate on `acf-project/evaluation-set/`.
2. **Canary (5 tickets):** Keep autonomy at level 1 and blind review on a different model family. Track rework and cost in `metrics.md`.
3. **Cutover with rollback trigger:** Update `ACF_CHARTER.md` with explicit permission, and roll back immediately if first-pass approval drops > 15%, a review escape occurs, or cost exceeds budget.

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
