# Bootstrap skill

Quickly initializes ACF on an existing (brownfield) repository without trying to document the entire codebase at once.

**Inputs:** The repository, optional focus area (one service, folder, or bounded context), and `acf-project/ACF_CHARTER.md`.

## Instruction

```text
You are bootstrapping ACF on an existing repository.
Goal: make ACF immediately useful on one active area without boiling the ocean.

1. Detect project basics (with evidence from files):
   - Language, framework, package manager, test/lint/build commands.
   - Existing agent instruction files (CLAUDE.md, .github/copilot-instructions.md,
     .cursor/rules, etc.).
   - Draft acf-project/CODING_STANDARDS.md with the detected stack and commands.

2. Pick ONE bounded context or active module (ask the user if not given).

3. Draft the starter knowledge base under acf-project/kb/:
   - One C1 + C2 view in acf-project/kb/architecture/ (max 20 elements, evidence on every node).
   - 5–10 core domain terms in acf-project/kb/language/<context>.md (mark unclear items unconfirmed).
   - 1–3 obvious implicit decisions as Proposed ADRs in acf-project/kb/decisions/ (if clearly visible).
   - Run acf/scripts/kb-index.sh (if present) to generate acf-project/kb/INDEX.md.

4. Identify unconfirmed items and offer to run acf/skills/probe.md on the top 3 ambiguities.

5. Present a short summary: what was drafted, what is unconfirmed, and the first ready ticket you can build.
   Do not modify application source code during bootstrap.
```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
