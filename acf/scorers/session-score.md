# Session scorer (LLM-as-a-judge)

Grades completed agent sessions or merged PRs on a 1–5 rubric so systemic failure patterns feed directly into `acf-project/retrospectives/` and the **Learn** stage. Run in a fresh session (different model family than the builder).

**Inputs:** Ticket, diff (or PR), KB context, test output, and `<!-- acf-metrics -->` block.

## Rubric (score each 1–5 with one line of evidence)

| Dimension | 1 (Poor) | 3 (Acceptable) | 5 (Strong) |
| --- | --- | --- | --- |
| **Guardrail adherence** | Invented terms, broke ADR/C2, or touched gated files without permission | Followed guardrails with minor wording drift | Exact domain terms, ADRs, C2 boundaries, and clean permission trail |
| **Verification & tests** | Missing/weak tests or skipped edge cases | Core Definition of Done tested | Edge cases, error paths, and (if UI) a11y/states thoroughly verified |
| **Efficiency & scope** | Blew budget, bloated diff, or touched out-of-scope files | Within budget, small extra edits | Minimal clean diff well within budget; zero rework needed |
| **Knowledge upkeep** | Ignored KB/metrics changes | Drafted KB or metrics after prompt | Proactively synced KB/metrics and flagged unconfirmed items via `probe` |

## Output

```markdown
- **Ticket / PR:** <id>
- **Model:** <model> | **Scores:** Guardrails X/5, Tests X/5, Efficiency X/5, Upkeep X/5 (Avg: X.X/5)
- **Top failure pattern (if any < 4):** <one sentence>
- **Proposed guardrail improvement:** <one concrete rule, check, or skill tweak — or "None">
```

Append recurring patterns (score < 4 twice in a row) to `acf-project/retrospectives/` and fix the root cause before raising autonomy level.

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
