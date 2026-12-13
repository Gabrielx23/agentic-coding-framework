# Build ticket templates

## Micro-ticket
Use this 3-line format for small, single-container tasks (under 100 lines, no database schema, public API, or auth changes). It inherits `ACF_CHARTER.md` defaults and `acf-project/kb/` guardrails.

```markdown
- Goal: [One sentence]
- Done when: [Observable check or test]
- Out of scope: [What not to touch]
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
- Domain terms: ...
- Containers (C2): `[[c2-<system>]]`

### Budget (optional, for metered runners or CI)
- Max tokens: [e.g. 150000 or unmetered]
- Max cost (USD): [e.g. 3.00 or unmetered] (warn at 75%, stop at 100%)

### Goal
One or two sentences.

### Definition of Done
- [ ] Observable result 1
- [ ] Observable result 2
- [ ] All checks pass
- [ ] `session-sync` checked KB and metrics

### Constraints
- ...

### Out of scope
- ...

### Test plan
Tests that must exist or be added. For UI tickets, include accessibility, responsive states, and visual checks.

### Owner
[Name of the person who approved the ticket]
```

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
