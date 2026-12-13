---
id: c2-subscriptions
type: architecture
level: c2
context: subscriptions
status: unconfirmed
approver: pending
tags: [architecture, c2, subscriptions]
links: ["[[c1-subscriptions]]", "[[subscriptions]]", "[[ADR-001-aggregate-boundaries]]"]
updated: 2026-10-01
---

# Subscriptions – C2

Technology choices (`?`) are unconfirmed until a person picks the stack.

```mermaid
C4Container
  title Subscription service – C2 containers
  Person(customer, "Customer", "Browses Plans and starts a Subscription")
  Person(ops, "Ops", "Changes Plans")
  System_Boundary(b, "Subscription service") {
    Container(api, "Subscription API", "?", "Plans and Subscription lifecycle")
    ContainerDb(db, "Subscription store", "?", "Plans and Subscriptions")
  }
  Rel(customer, api, "Starts and cancels Subscriptions", "HTTPS")
  Rel(ops, api, "Manages Plans", "HTTPS")
  Rel(api, db, "Reads and writes", "?")
```
