# Model evaluation and transition

- Date: YYYY-MM-DD
- Role: Build | Blind review
- Owner: `<name>`
- Baseline: `<model@version>`
- Candidate: `<model@version>`

## 1. Offline evaluation (`acf/scripts/eval-model.sh`)

| Metric | Baseline | Candidate | Delta |
| --- | --- | --- | --- |
| Pass rate (tests and lint) | | | |
| Guardrail adherence | | | |
| Blind-review first-pass rate | | | |
| Avg tokens / Avg cost (USD) | | | |

Recommendation: `GO | CANARY ONLY | NO-GO` (one-sentence reason)
Approver: `pending | <name>`

## 2. Canary rollout (first 5 tickets)
- [ ] Keep autonomy at `1` (Supervised) and blind review on a different model family.
- [ ] Tag canary PRs with `model: <candidate>` in `<!-- acf-metrics -->` (or score with `acf/scorers/session-score.md`).

## 3. Cutover and rollback trigger
- [ ] Update `acf-project/ACF_CHARTER.md` with permission and note the date in `metrics.md`.
- [ ] Roll back if over the first 10 tasks: first-pass approval drops more than 15%, a review escape occurs, or average cost exceeds budget.

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
