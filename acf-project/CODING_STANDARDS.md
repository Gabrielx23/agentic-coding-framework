# Coding standards

Keep this file short. Let linters, formatters, and type checkers handle style rules. List only principles and conventions that tools do not check.

## Principles
- Deep modules: hide complexity behind small, clear interfaces. Avoid shallow wrappers that only forward calls.
- Locality of Behaviour (LoB): keep related behaviour, rules, and tests close together so a change is easy to follow in one place.
- KISS: pick the simplest solution that satisfies the ticket.
- YAGNI: implement only what the ticket asks for. Skip unused options and extra abstractions.

## Stack and tooling
- Language / runtime: [fill]
- Formatter / linter: [fill]
- Test command: [fill]

## Project conventions
- (Add team conventions that linters do not enforce.)

## Error handling and logging
- (How errors are wrapped, logged, and returned.)

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
