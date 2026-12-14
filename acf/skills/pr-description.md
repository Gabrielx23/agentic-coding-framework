# PR description skill

Makes the building agent write each pull request in one fixed structure, with a machine-readable metrics block so CI updates `acf-project/metrics.md` automatically.

**Inputs:** The ticket, the diff, session-sync results, and token/cost totals.

## Instruction

```text
Write the pull request description with these sections:

## What changed
Two or three sentences: the change and the reason.

## Ticket
The ticket link.

## How to verify
The exact steps for a reviewer.

## Not changed
Related items that you did not change on purpose.

## Permission-gated changes
List any Ask-before-changing files edited, who approved them, and why (or "None").

## Knowledge base updates
List any acf-project/kb/ updates drafted by session-sync, and any unconfirmed/Proposed
items that need human confirmation (or "None").

## New tickets
Follow-up tickets that this work caused.

<!-- acf-metrics
ticket: <ticket-id>
job_type: build-from-spec | frontend-build | probe | decision-record | architecture-view | refinement
model: <model-name>
review_model: <review-model-or-pending>
tokens_used: <integer-from-runner | unmetered>
cost_usd: <number-from-runner | unmetered>
budget_usd: <number | unmetered>
rework_cycles: <integer>
first_pass_approved: pending | true | false
-->
Never guess or invent token/cost numbers; write `unmetered` if your harness does not report them.
```

See [Part 4, Chapter 7](../guide/04-verification.md).

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
