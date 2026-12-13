---
id: lang-subscriptions
type: language
context: subscriptions
status: confirmed
approver: Product owner (example)
tags: [language, subscriptions]
links: ["[[ADR-001-aggregate-boundaries]]", "[[c2-subscriptions]]"]
updated: 2026-10-01
---

# subscriptions ubiquitous language

## Subscription

- **Definition:** A contract that gives a Customer access to a Plan for a period of time.
- **Rules and states:** `pending`, `active`, or `cancelled`. See `[[ADR-001-aggregate-boundaries]]`.
- **Related:** `[[c2-subscriptions]]`
- **Evidence:** `person: Product owner (example)`
- **Status:** confirmed

## Plan

- **Definition:** A named package of features with a fixed price.
- **Related:** `[[ADR-001-aggregate-boundaries]]`, `[[c2-subscriptions]]`
- **Evidence:** `person: Product owner (example)`
- **Status:** confirmed
