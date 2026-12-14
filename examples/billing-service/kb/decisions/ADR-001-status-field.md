---
id: ADR-001
type: decision
context: billing
status: Accepted
approver: Tech lead (example)
tags: [adr, billing]
links: ["[[billing]]", "[[c2-billing]]"]
updated: 2026-10-01
---

# ADR-001: Explicit status on Invoice

## Context
The code calculates the status from payment flags and void flags. This is slow and causes errors.
Evidence: `person: Tech lead (example)`

## Decision
Invoice (`[[billing]]`) has an explicit status field: `draft`, `issued`, `paid`, `void`.
All status changes go through one function.
Evidence: `person: Tech lead (example)`

## Alternatives rejected
- Keep the calculated status: the errors continue.

## Consequences
Queries become simple. Remove the calculation code over time.
Related: `[[billing]]`, `[[c2-billing]]`
