---
id: ADR-001
type: decision
context: subscriptions
status: Accepted
approver: Tech lead (example)
tags: [adr, subscriptions]
links: ["[[subscriptions]]", "[[c2-subscriptions]]"]
updated: 2026-10-01
---

# ADR-001: Aggregate boundaries

## Context
We need clear consistency boundaries from the first commit.
Evidence: `person: Tech lead (example)`

## Decision
Subscription and Plan (`[[subscriptions]]`) are separate aggregates.
A Subscription refers to a Plan by its identifier only.
Evidence: `person: Tech lead (example)`

## Alternatives rejected
- One aggregate for both: every Plan change locks all Subscriptions.

## Consequences
Each aggregate has its own directory and public interface.
Related: `[[subscriptions]]`, `[[c2-subscriptions]]`
