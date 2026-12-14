# Coding rules

Read this file and `acf-project/CODING_STANDARDS.md` before writing or refactoring code.

## Principles
- Deep modules: put real behaviour behind a small, simple interface. Avoid shallow wrappers that only pass calls through.
- Locality of Behaviour (LoB): keep related logic, validation, and state close together so a reader can understand one unit without jumping across many files.
- KISS: write plain, direct code instead of clever abstractions.
- YAGNI: build only what the ticket requires. Do not add unused options, extra hooks, or future-proofing.

## Structure
- Do not add circular dependencies.
- Do not add a public API unless the ticket asks for one.
- Put changes only in the containers listed by the ticket (C2 view).
- Use the domain terms from `acf-project/kb/language/`.

## Quality
- Write tests for all new public behaviour and every item in the Definition of Done.
- Match the error handling and style of nearby code.
- Do not add a TODO comment without a ticket link.
- Keep the diff focused on the ticket.

## Safety
- Never commit secrets, credentials, or tokens.
- Stay within the ticket budget when metered (stop and ask at 100%).

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
