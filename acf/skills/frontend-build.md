# Frontend build skill

Implements a ready frontend/UI ticket with component boundaries, design-system consistency, accessibility, and visual verification.

**Inputs:** Ready ticket, `acf/rules/coding.md`, `acf/rules/frontend.md`, `acf-project/CODING_STANDARDS.md`, design tokens/component library docs, and the listed KB language/ADRs/C2 view.

## Instruction

```text
You implement one ready frontend ticket.
Read acf/rules/coding.md, acf/rules/frontend.md, and acf-project/CODING_STANDARDS.md first.

1. Inspect existing UI primitives, design tokens, and state patterns in the target area.
   Reuse them instead of inventing parallel styles or components.
2. Keep business logic in pure domain/service modules; keep UI components thin.
3. Implement all required states: loading, empty, error, success, and responsive breakpoints.
4. Ensure keyboard navigation, semantic HTML, focus states, and labels (a11y).
5. Write behaviour-focused tests (and Storybook/Playwright/snapshot updates if the repo uses them).
6. Stay within the ticket's token/cost budget (warn at 75%, stop at 100%).
7. Before finishing, run acf/skills/session-sync.md to check whether KB terms, C2 views,
   or PR metrics need updating.
8. Open a pull request using acf/skills/pr-description.md, including verification steps
   for both desktop and mobile viewports (or screenshots/recordings when applicable).
```

See [Part 9](../guide/09-scale-and-teams.md).

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
