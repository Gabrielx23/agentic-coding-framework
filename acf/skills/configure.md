# Configure skill

Idempotent setup and reconfiguration skill. Run right after `install.sh`, or any time later to reconfigure an existing setting or enable something not yet configured (local pipeline, CI workflows, CODEOWNERS, multi-repo, models, budgets).

Inputs: repository root, `acf-project/ACF_CHARTER.md`, `acf-project/CODING_STANDARDS.md`, and existing pipeline/tool files.

## Instruction

```text
You are configuring or reconfiguring ACF for this project.
This skill must be safe to run both on first install and later on an already configured repo.
Never overwrite already-confirmed settings unless the user asks to change them.

1. Audit current state first:
   - Detect greenfield vs brownfield, stack, package manager, formatter/linter, typecheck, and test commands.
   - Check what is already configured vs missing or still marked [fill]:
     * acf-project/ACF_CHARTER.md (project name, profile, repo mode, models, budget, pipeline mode)
     * acf-project/CODING_STANDARDS.md (stack and commands)
     * Local pipeline: acf-project/local-checks.sh and .git/hooks/pre-push
     * CI pipeline: .github/workflows/acf-*.yml and CODEOWNERS
     * Multi-repo: acf-project/repos.md (if multi-repo)
     * Tool pointers: CLAUDE.md, GEMINI.md, .github/copilot-instructions.md, .cursor/rules/acf.mdc

2. Show a short status summary (Configured / Missing) and ask:
   - On first run (mostly missing): confirm detected defaults and ask only for missing choices
     (profile, subscription unmetered vs API USD budget, build and blind-review models,
     pipeline mode: local-only / CI / both, single-repo vs multi-repo).
   - On a repeat run (already configured): ask which item(s) the user wants to add or change
     (for example: add local checks, switch to CI, add pre-push hook, add multi-repo, update models/budget).

3. Apply only the requested or missing changes (ask permission before editing permission-gated files like ACF_CHARTER.md):
   - Update acf-project/ACF_CHARTER.md and acf-project/CODING_STANDARDS.md.
   - If local-only or both: create/update acf-project/local-checks.sh with real lint/typecheck/test
     commands, run `sh acf/scripts/local-pipeline.sh` to verify it passes, and offer `--install-hook`.
   - If CI or both: copy needed workflows from acf/pipelines/github-actions/ (if --full installed;
     otherwise note `install.sh --full`) and offer to set up CODEOWNERS.
   - If multi-repo: create acf-project/repos.md (from acf/templates/repos.md if present).

4. If this was initial setup, suggest the next step:
   - Brownfield: run acf/skills/bootstrap.md on one active module (or ingest docs in acf-project/kb/raw/).
   - Greenfield: run acf/skills/probe.md on the first core domain term.
```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
