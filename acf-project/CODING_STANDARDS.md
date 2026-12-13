# Coding standards

Keep this file short. Let linters, formatters, and type checkers enforce mechanical rules; list only principles and conventions tools cannot check.

## Core principles

- **Deep modules:** Hide complexity behind small, clear interfaces. Avoid shallow wrappers that only forward calls.
- **Locality of Behaviour (LoB):** Keep related behaviour, rules, and tests close together so a change is easy to understand in one place.
- **KISS:** Choose the simplest solution that satisfies the ticket cleanly; avoid unnecessary indirection. 
- **YAGNI:** Implement only what the ticket asks for—no speculative features, unused options, or premature generalizations. Ideal code is a non existing code.

## Stack & tooling

- Language / runtime: [fill]
- Formatter / linter: [fill]
- Test command: [fill]

## Project conventions

- (Add team conventions that linters do not enforce.)

## Error handling & logging

- (How errors are wrapped, logged, and returned.)

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->