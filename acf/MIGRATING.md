# Migrating ACF

## v0.1.0 to v0.2.0

### What changed
1. Knowledge base layout: `acf-project/ubiquitous-language/`, `acf-project/adr/`, and `acf-project/architecture/` moved into `acf-project/kb/language/`, `acf-project/kb/decisions/`, and `acf-project/kb/architecture/`. Notes use YAML frontmatter, `[[wikilinks]]`, and a generated `acf-project/kb/INDEX.md`.
2. Smaller `AGENTS.md`: coding rules moved to `acf/rules/coding.md` and `acf-project/CODING_STANDARDS.md`.
3. Permission-gated edits: `Never change` rules became `Ask before changing`.
4. Session sync: agents check whether `acf-project/kb/` and `metrics.md` need updates during or after each session (`acf/skills/session-sync.md`).
5. Metrics and budgets: pull request descriptions include `<!-- acf-metrics ... -->` and tickets have an optional `Budget` section.

### Upgrade steps

1. Replace `acf/` (keeps `acf/NOTICE.md` and leaves `acf-project/` intact):
   ```sh
   curl -fsSL https://raw.githubusercontent.com/Gabrielx23/agentic-coding-framework/main/install.sh | sh -s -- --ref v0.2.0
   ```
2. Move v0.1.0 knowledge files into `acf-project/kb/`:
   ```sh
   sh acf/scripts/migrate-v0.2.sh --dry-run
   sh acf/scripts/migrate-v0.2.sh
   ```
3. Compare your root `AGENTS.md` with `AGENTS.acf-example.md`, merge the updated rules, keep your project overrides, and delete `AGENTS.acf-example.md`.
4. Add the `Project profile`, `Default ticket budgets`, and `Conditional gates` sections from `acf/templates/acf-charter.md` to `acf-project/ACF_CHARTER.md`.
5. Move stack-specific coding conventions from `AGENTS.md` into `acf-project/CODING_STANDARDS.md`.
6. Update `CODEOWNERS`: replace `/acf-project/ubiquitous-language/`, `/acf-project/adr/`, and `/acf-project/architecture/` with `/acf-project/kb/`.
7. Optional CI workflows (requires `--full`):
   ```sh
   mkdir -p .github/workflows
   cp acf/pipelines/github-actions/acf-pr-checks.yml .github/workflows/
   cp acf/pipelines/github-actions/acf-metrics.yml .github/workflows/
   ```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
