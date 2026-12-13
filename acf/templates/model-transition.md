# Model evaluation & transition

- **Date:** YYYY-MM-DD | **Role:** Build | Blind review | **Owner:** `<name>`
- **From (baseline):** `<model@version>` | **To (candidate):** `<model@version>`

## 1. Offline evaluation (`acf/scripts/eval-model.sh`)

| Metric | Baseline | Candidate | Delta |
| --- | --- | --- | --- |
| Pass rate (tests + lint) | | | |
| Guardrail adherence | | | |
| Blind-review first-pass rate | | | |
| Avg tokens / Avg cost (USD) | | | |

**Recommendation:** `GO | CANARY ONLY | NO-GO` — [1-sentence rationale]
**Approver:** `pending | <name>`

## 2. Canary rollout (first 5 tickets)
- [ ] Keep autonomy at `1` (Supervised) and blind review on a **different model family**.
- [ ] Tag canary PRs with `model: <candidate>` in `<!-- acf-metrics -->` (or run `acf/scorers/session-score.md`).

## 3. Cutover & rollback trigger
- [ ] Update `acf-project/ACF_CHARTER.md` with explicit permission and note the date in `metrics.md`.
- [ ] **Rollback immediately** if over the first 10 tasks: first-pass approval drops > 15%, a review escape occurs, or average cost exceeds budget.

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
