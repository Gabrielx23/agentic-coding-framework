# Build ticket templates

## Micro-ticket (fast track)
Use this 3-line format for small, single-container tasks (< 100 LOC, no DB schema, public API, or auth changes). Inherits `ACF_CHARTER.md` defaults and the context's `acf-project/kb/` guardrails automatically.

```markdown
- **Goal:** [One sentence]
- **Done when:** [Observable check / test that proves it works]
- **Out of scope:** [What not to touch]
```

---

## Standard ticket

```markdown
## [Short title]

### Context
- Blueprint: [link or N/A]
- Bounded context: [name] (`[[<name>]]` in `acf-project/kb/language/<name>.md`)
- Repo: [repo name, if multi-repo]

### Guardrails
- Decision records: `[[ADR-001-...]]`
- Domain terms: …
- Containers (C2): `[[c2-<system>]]` → …

### Budget (optional — metered runners/CI)
- Max tokens: [e.g. 150000 or unmetered]
- Max cost (USD): [e.g. 3.00 or unmetered] (warn at 75%, hard stop at 100%)

### Goal
One or two sentences.

### Definition of Done
- [ ] Observable result 1
- [ ] Observable result 2
- [ ] All checks pass
- [ ] `session-sync` checked KB and metrics

### Constraints
- …

### Out of scope
- …

### Test plan
The tests that must exist or that you must add. (For UI tickets: include a11y, responsive states, and visual/component checks.)

### Owner
[Name of the person who approved the ticket]
```

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
