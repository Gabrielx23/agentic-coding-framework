# Language entry template

Save entries in `acf-project/kb/language/<context>.md`. One file per bounded context. Link related ADRs and C2 views using `[[wikilinks]]`.

```markdown
---
id: lang-<context>
type: language
context: <context>
status: unconfirmed # confirmed | unconfirmed
approver: pending   # pending | <name>
tags: [language, <context>]
links: ["[[c2-<context>]]"]
updated: YYYY-MM-DD
---

# <context> ubiquitous language

## TermName

- **Definition:** one sentence.
- **Rules and states:** the exact rules that apply.
- **Not to be confused with:** `[[OtherTerm]]` or related terms.
- **Prohibited synonyms:** words that must not replace this term.
- **Related:** `[[ADR-001-...]]`, `[[c2-<context>]]`
- **Evidence:** `<file path | ticket | document | person: name>`
- **Status:** confirmed | unconfirmed
```

Mark every item without evidence `unconfirmed`. A named domain expert must approve the file before agents treat terms as accepted.

See [Part 2, Chapter 3](../guide/02-shared-meaning.md).

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
