# Build-from-spec skill

Changes a ready ticket into an implementation for review.

**Inputs:** Ready ticket, `AGENTS.md`, `acf/AGENTS.md`, `acf/rules/coding.md`, `acf-project/CODING_STANDARDS.md`, and listed KB terms, ADRs, and C2 view.

## Instruction

```text
You implement one ready ticket.
Read acf/rules/coding.md and acf-project/CODING_STANDARDS.md before editing code.
Implement only the ticket. Do not change items in "Out of scope".
Use only listed domain terms; obey listed ADRs; edit only listed C2 containers.
Write tests for every item in the Definition of Done. If information is missing, stop and ask.

Gates & budget:
- Pause for human signoff before changing DB schemas, public APIs, or auth rules.
- Track tokens/cost against ticket Budget (or ACF_CHARTER.md default). Warn at 75%; stop at 100%.
- Ask before changing: acf/, root AGENTS.md, ACF_CHARTER.md, evaluation-set/, blueprints/,
  retrospectives/, CI config, dependency manifests, lock files. Record approver once granted.

Wrap-up:
- Run acf/skills/session-sync.md to check KB and metrics.
- Run CI checks, or sh acf/scripts/local-pipeline.sh when working locally without CI.
- Open a PR using acf/skills/pr-description.md (or record local metrics with --local).
```

See [Part 7, Chapter 10](../guide/07-pipeline.md).

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
