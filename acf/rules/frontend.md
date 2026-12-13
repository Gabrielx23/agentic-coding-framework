# Frontend rules

Load this file (in addition to `acf/rules/coding.md`) for any UI or frontend ticket.

## Component & state boundaries
- Keep business rules out of UI components; put domain logic in pure modules/hooks/services.
- Prefer composition and small, single-responsibility components over deeply nested prop drilling.
- Reuse existing design tokens, theme variables, and shared primitives; do not hardcode ad-hoc colours, spacing, or z-index values when tokens exist.
- Keep local UI state local; elevate state only when multiple sibling views require it.

## Accessibility (a11y)
- Use semantic HTML (`button`, `a`, `nav`, `main`, `label`, headings in order) before reaching for ARIA.
- Every interactive control must be keyboard-accessible with visible focus states.
- Images and icon-only buttons require meaningful `alt` / `aria-label`.

## States & responsiveness
- Handle loading, empty, error, and success states explicitly.
- Verify mobile and desktop viewports; do not break layout on narrow screens.

## Verification
- Add component/behaviour tests (prefer testing user-visible behaviour over internal implementation details).
- Run visual/Storybook/Playwright or a11y checks if configured in the repo.

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
