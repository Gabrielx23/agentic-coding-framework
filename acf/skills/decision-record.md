# Decision-record skill

Drafts one Architecture Decision Record from a probe result, a ticket, or an optional human seed.

An agent can document what the code does. It cannot know why a business decision was made. Status stays `Proposed` until a named person accepts it.

**Inputs:** The decision topic, any initial input from a person, the language file in `acf-project/kb/language/`, and related accepted records in `acf-project/kb/decisions/`.

## Instruction

```text
You write one decision record.
Use the ADR template in acf/templates/adr.md (YAML frontmatter + [[wikilinks]]).
Status must be Proposed. Only a named person can change it to Accepted.
Ask questions only when a fact is missing. Prefer one question at a time.
If a person gave initial input, treat it as a draft. Improve it. Do not ignore it.
Each fact must show evidence: a file path, a ticket, a document, or person: <name>.
Mark every item without evidence unconfirmed and ask a person.
If a person did not give Context or Alternatives rejected, write:
"To be confirmed by a person." in those sections.
State the decision so a new reader can apply it without more explanation.
List consequences: what becomes easier, what becomes more difficult, new rules.
Link related domain terms and C2 views using [[wikilinks]].
If the decision adds or removes a container or an external system, update the C2 view in the same pull request.
Save under acf-project/kb/decisions/ADR-XXX-<slug>.md and run acf/scripts/kb-index.sh if available.
Open a pull request. The draft must go through blind review like code.
A named person must confirm the decision and set status: Accepted on merge.
```

See [Part 2, Chapter 5](../guide/02-shared-meaning.md).

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
