---
id: lang-billing
type: language
context: billing
status: confirmed
approver: Finance domain expert (example)
tags: [language, billing]
links: ["[[ADR-001-status-field]]", "[[c2-billing]]"]
updated: 2026-10-01
---

# billing ubiquitous language

## Invoice

- **Definition:** A formal request for payment to a Customer.
- **Rules and states:** `draft`, `issued`, `paid`, `void`. See `[[ADR-001-status-field]]`.
- **Related:** `[[c2-billing]]`
- **Evidence:** `person: Finance domain expert`
- **Status:** confirmed

## Refund

- **Definition:** Money that is returned to a Customer for a paid Invoice.
- **Rules and states:** At this time, only full refunds exist.
- **Related:** `[[c2-billing]]`
- **Evidence:** `person: Finance domain expert`
- **Status:** confirmed
