# Frontend rules

Read this file and `acf/rules/coding.md` before UI work.

## Components and state
- Keep business rules out of UI components. Put domain logic in plain modules, hooks, or services.
- Keep components small and focused. Avoid deep prop drilling.
- Reuse existing design tokens, theme variables, and shared primitives instead of hardcoding colours, spacing, or z-index values.
- Keep local UI state local. Lift state only when sibling views share it.

## Accessibility
- Use semantic HTML (`button`, `a`, `nav`, `main`, `label`, ordered headings) before reaching for ARIA.
- Every interactive control must work with a keyboard and show a visible focus state.
- Images and icon-only buttons need `alt` or `aria-label`.

## States and layout
- Handle loading, empty, error, and success states.
- Check mobile and desktop viewports.

## Verification
- Test user-visible behaviour rather than internal implementation details.
- Run Storybook, Playwright, or accessibility checks if configured in the repo.

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
