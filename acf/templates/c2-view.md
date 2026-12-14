# C2 view template

Keep architecture views as text in `acf-project/kb/architecture/`. Maximum 20 elements in one view.

```markdown
---
id: c2-<system>
type: architecture
level: c2
context: <context>
status: unconfirmed # confirmed | unconfirmed
approver: pending   # pending | <name>
tags: [architecture, c2, <context>]
links: ["[[c1-<system>]]", "[[<context>]]"]
updated: YYYY-MM-DD
---

# <System> – C2 containers

```mermaid
C4Container
  title <System> – C2 containers
  Person(user, "<Role>", "<What the role does>")
  System_Ext(ext, "<External system>", "<Purpose>")
  System_Boundary(b, "<System>") {
    Container(app, "<Container>", "<Technology>", "<Responsibility>")
    ContainerDb(db, "<Data store>", "<Technology>", "<Data>")
  }
  Rel(user, app, "<Verb phrase>", "<Technology>")
  Rel(app, db, "<Verb phrase>", "<Technology>")
  Rel(app, ext, "<Verb phrase>", "<Technology>")
```

## Evidence
- `app`: `<file path | deployment manifest | person: name>`
- `db`: `<file path | person: name>`
- `ext`: `<file path | person: name>`
```

The C4 model was created by Simon Brown (https://c4model.com). See [Part 2, Chapter 5](../guide/02-shared-meaning.md).

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
