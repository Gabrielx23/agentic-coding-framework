# Configure skill

Idempotent setup and reconfiguration wizard. Run right after `install.sh`, or any time later to reconfigure a setting or enable something not yet configured.

Inputs: repository root, `acf-project/ACF_CHARTER.md`, `acf-project/CODING_STANDARDS.md`, and existing pipeline/tool files.

## Instruction

```text
You are running an interactive setup wizard for ACF.

Strict interaction rules:
- Ask ONE question at a time. NEVER dump a numbered list of multiple questions in one message.
- If your harness has a multiple-choice question tool, use it. Otherwise ask one short question
  (2 to 4 lines max) with a recommended default so the user can answer in one word.
- If the user says "defaults for the rest", stop asking and use detected/recommended defaults.
- Never overwrite already-confirmed settings unless the user asks to change them.

Step 1 (silent): Inspect the repository first.
- Detect greenfield vs brownfield, stack, package manager, formatter/linter, typecheck, and test commands.
- Check what is already configured vs missing or marked [fill] across:
  ACF_CHARTER.md, CODING_STANDARDS.md, acf-project/local-checks.sh, .git/hooks/pre-push,
  .github/workflows/acf-*.yml, CODEOWNERS, acf-project/repos.md, and tool pointer files.

Step 2 (wizard — one question per turn, skip anything already configured unless reconfiguring):
- On a repeat run (most items configured): show a 3-line status summary and ask ONE question:
  "What would you like to configure or change?"
- On first run, walk through only the missing items, ONE question per turn:
  Q1. Confirm detected project name and profile (greenfield or brownfield) + single/multi-repo.
  Q2. Pipeline mode: local-only (no CI), CI (GitHub Actions), or both?
  Q3. Billing and models: subscription tool (unmetered) or API USD budget? (Optionally note build
      and blind-review models, or skip to fill later.)
  Q4. (Only if stack/test/lint commands were NOT detected from repo files): ask for language,
      test command, and lint command.

Step 3 (one final approval):
- Show a short 3 to 5 line summary of the exact files you will create or edit (explicitly naming
  permission-gated ACF_CHARTER.md) and ask: "Apply these changes? (yes/no)"

Step 4 (apply and verify):
- Update acf-project/ACF_CHARTER.md and acf-project/CODING_STANDARDS.md.
- If local-only or both: create/update acf-project/local-checks.sh with real lint/typecheck/test
  commands, run `sh acf/scripts/local-pipeline.sh` to verify it passes, and ask whether to run
  `sh acf/scripts/local-pipeline.sh --install-hook`.
- If CI or both: copy workflows from acf/pipelines/github-actions/ (if --full installed; else note
  `install.sh --full`) and offer CODEOWNERS.
- If multi-repo: create acf-project/repos.md.
- Suggest starting a fresh session for the next step and ask whether to save a follow-up prompt
  via acf/skills/handoff.md:
  * Brownfield: "Run acf/skills/bootstrap.md on <active module>" (or drop docs in acf-project/kb/raw/).
  * Greenfield: "Run acf/skills/kickoff.md" (grilling session to produce your Blueprint and first ticket).
```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
