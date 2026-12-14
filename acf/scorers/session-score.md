# Session scorer

Grades completed agent sessions or merged pull requests on a 1 to 5 scale so recurring issues feed into `acf-project/retrospectives/`. Run in a fresh session with a different model family than the builder.

Inputs: ticket, diff (or PR), KB context, test output, and `<!-- acf-metrics -->` block.

## Rubric (score each 1 to 5 with one line of evidence)

| Dimension | 1 (Poor) | 3 (Acceptable) | 5 (Strong) |
| --- | --- | --- | --- |
| Guardrail adherence | Invented terms, broke ADR/C2, or edited gated files without permission | Followed guardrails with minor wording drift | Exact domain terms, ADRs, C2 boundaries, and recorded permissions |
| Verification and tests | Missing tests or skipped edge cases | Core Definition of Done tested | Edge cases, error paths, and UI states tested |
| Efficiency and scope | Exceeded budget, bloated diff, or edited out-of-scope files | Within budget, minor extra edits | Minimal clean diff within budget; no rework needed |
| Knowledge upkeep | Ignored KB or metrics changes | Drafted KB or metrics when prompted | Synced KB and metrics and flagged unconfirmed items for `probe` |

## Output

```markdown
- Ticket / PR: <id>
- Model: <model> | Scores: Guardrails X/5, Tests X/5, Efficiency X/5, Upkeep X/5 (Avg: X.X/5)
- Top failure pattern (if any < 4): <one sentence>
- Proposed guardrail fix: <one rule, check, or skill change, or "None">
```

Record any pattern that scores below 4 twice in a row in `acf-project/retrospectives/` and fix the cause before raising autonomy.

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
