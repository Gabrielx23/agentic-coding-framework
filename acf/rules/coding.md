# Coding rules

Load this file before writing or refactoring code. Also read `acf-project/CODING_STANDARDS.md` if present.

## Design principles
- **Deep modules:** Put substantial behaviour behind a small, simple interface. Avoid shallow pass-through wrappers that add indirection without hiding complexity.
- **Locality of Behaviour (LoB):** Keep related logic, validation, and state close together so a reader (human or agent) can understand what a unit does without jumping across many files.
- **KISS:** Prefer straightforward, explicit code over clever abstractions or premature patterns.
- **YAGNI:** Build only what the current ticket requires. Do not add speculative abstractions, unused config flags, or "just in case" extensibility.

## Structure
- Do not add circular dependencies.
- Do not add a public API unless the ticket tells you to.
- Put each change in the containers that the ticket lists (C2 view).
- Follow the project's bounded contexts and domain terms from `acf-project/kb/language/`.

## Quality
- Write tests for all new public behaviour and every item in the Definition of Done.
- Match the error handling and style of the nearby code.
- Do not add a TODO comment without a ticket link.
- Keep diffs focused on the ticket; do not bundle unrelated refactors.

## Safety
- Never commit secrets, credentials, or tokens.
- Keep changes within the ticket's token/cost budget (stop and ask at 100%).

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
