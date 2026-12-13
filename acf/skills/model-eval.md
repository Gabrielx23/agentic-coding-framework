# Model evaluation skill

Evaluates a candidate model against the current baseline model using `acf-project/evaluation-set/` before switching models in `ACF_CHARTER.md`.

**Inputs:** Baseline model, candidate model, `acf-project/evaluation-set/` cases, and `acf/templates/model-transition.md`.

## Instruction

```text
You are running a controlled model evaluation before a model transition.
Do not edit ACF_CHARTER.md until a person approves the transition report.

1. Verify at least 3–5 representative cases exist in acf-project/evaluation-set/
   (using acf/templates/eval-case.md). If empty, help the user pick 3–5 recent
   merged tickets (mix of build, bugfix, and Define/probe) as the evaluation set.

2. Run both the baseline model and the candidate model on the exact same cases
   with the exact same guardrails and ticket budgets (use acf/scripts/eval-model.sh
   or run each case in a clean session).

3. Score every case on:
   - Tests pass (YES/NO)
   - Guardrail adherence: domain terms, ADRs, C2 boundaries, permission-gated paths (YES/NO)
   - Blind-review result (APPROVE | REQUEST CHANGES | NEEDS HUMAN REVIEW)
   - Tokens used, cost (USD), and wall-clock time

4. Fill the side-by-side comparison and recommendation (`GO | CANARY ONLY | NO-GO`) in
   `acf/templates/model-transition.md` and ask a person to approve the staged rollout.
```

See [Part 9](../guide/09-scale-and-teams.md).

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
