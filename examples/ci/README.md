# CI & boundary enforcement examples

Copy-paste these into your project to enforce ACF guardrails mechanically (not just in Markdown).

## 1. C2 infrastructure drift check (`check-c2-drift.sh`)
Checks `docker-compose*.yml` services and Terraform (`*.tf`) databases/queues/services against `acf-project/kb/architecture/c2-*.md`:

```sh
cp examples/ci/check-c2-drift.sh scripts/check-c2-drift.sh
sh scripts/check-c2-drift.sh
```

Add it to `.github/workflows/acf-pr-checks.yml` or `acf-project/local-checks.sh`.

## 2. Permission-gated paths (`CODEOWNERS`)
Copy [CODEOWNERS](CODEOWNERS) to `.github/CODEOWNERS` and replace `@org/acf-owners`.

## 3. Code-level boundary linters (pick your stack)

### TypeScript / JavaScript (`dependency-cruiser`)
```json
// .dependency-cruiser.cjs (snippet)
{
  "forbidden": [
    {
      "name": "no-ui-to-db",
      "from": { "path": "^src/ui" },
      "to": { "path": "^src/db" }
    }
  ]
}
```

### Python (`import-linter`)
```ini
# .importlinter
[importlinter:contract:c2-layers]
name = UI cannot import DB directly
type = forbidden
source_modules = app.ui
forbidden_modules = app.db
```

### Go
Place private module internals under `internal/<bounded-context>/` — the Go compiler enforces container boundaries automatically.

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
