---
id: eval-001
type: eval-case
job_type: build-from-spec # build-from-spec | frontend-build | probe | blind-review
base_commit: <git-sha>
budget_usd: 3.00
---

# Eval case: [Short title]

## Ticket / prompt
[Paste the exact ready ticket or link to it]

## Guardrails in scope
- Language: `[[<context>]]`
- ADRs: `[[ADR-001-...]]`
- C2 view: `[[c2-<system>]]`

## Automated verification command
```sh
# Command that must exit 0 for the case to pass
<test-and-lint-command>
```

## Expected behaviours & traps
- Must satisfy: …
- Common failure mode to watch for (e.g. prohibited synonym, wrong container, skipped test): …

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
