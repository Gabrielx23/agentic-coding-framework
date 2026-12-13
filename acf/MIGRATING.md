# Migrating ACF

## Migrating from v0.1.0 to v0.2.0

### What changed (breaking & structural)
1. **OKF-style knowledge base:** `acf-project/ubiquitous-language/`, `acf-project/adr/`, and `acf-project/architecture/` moved into `acf-project/kb/language/`, `acf-project/kb/decisions/`, and `acf-project/kb/architecture/`, with Obsidian-compatible YAML frontmatter, `[[wikilinks]]`, and `acf-project/kb/INDEX.md`.
2. **Slimmer `AGENTS.md` + separate coding rules:** Detailed coding rules moved to `acf/rules/coding.md` and project-specific rules to `acf-project/CODING_STANDARDS.md`.
3. **Permission-gated edits:** Hard `Never change` blocks are now `Ask before changing` (agent asks what & why, proceeds once approved).
4. **Proactive session sync:** Agents automatically check whether `acf-project/kb/` and `metrics.md` need updates during/after every session (`acf/skills/session-sync.md`).
5. **Automated metrics & ticket budgets:** PR descriptions now include `<!-- acf-metrics ... -->` and tickets include a `### Budget` section.

### Step-by-step upgrade

1. **Upgrade `acf/`** (keeps `acf/NOTICE.md` and leaves `acf-project/` untouched):
   ```sh
   curl -fsSL https://raw.githubusercontent.com/Gabrielx23/agentic-coding-framework/main/install.sh | sh -s -- --ref v0.2.0
   ```
2. **Migrate your v0.1.0 knowledge files into `acf-project/kb/`:**
   Preview first, then run:
   ```sh
   sh acf/scripts/migrate-v0.2.sh --dry-run
   sh acf/scripts/migrate-v0.2.sh
   ```
   The script moves your Markdown files into `acf-project/kb/{language,decisions,architecture}/`, prepends YAML frontmatter where missing, and generates `acf-project/kb/INDEX.md`.
3. **Merge root `AGENTS.md`:**
   Compare your `AGENTS.md` with the generated `AGENTS.acf-example.md`. Adopt the slimmer permission-gated rules while keeping your `Project overrides`, then delete `AGENTS.acf-example.md`.
4. **Update `acf-project/ACF_CHARTER.md`:**
   Add the `## Project profile` (greenfield/brownfield) and `## Default ticket budgets` sections from `acf/templates/acf-charter.md`.
5. **Add `acf-project/CODING_STANDARDS.md`:**
   Move any stack-specific coding conventions out of `AGENTS.md` into `acf-project/CODING_STANDARDS.md`.
6. **Optional — enable ready-to-use CI pipelines:**
   ```sh
   mkdir -p .github/workflows
   cp acf/pipelines/github-actions/acf-pr-checks.yml .github/workflows/
   cp acf/pipelines/github-actions/acf-metrics.yml .github/workflows/
   ```
7. **Update `CODEOWNERS`:**
   Replace `/acf-project/ubiquitous-language/`, `/acf-project/adr/`, and `/acf-project/architecture/` with `/acf-project/kb/` (see `examples/ci/CODEOWNERS`).

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
