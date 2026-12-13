---
id: repo-manifest
type: manifest
status: active
updated: YYYY-MM-DD
---

# Multi-repo manifest

Use this file (`acf-project/repos.md`) when one system spans multiple Git repositories.

## Central knowledge base
- **KB repository:** `org/project-kb` (or this repo if colocated)
- **Sync method:** git submodule (`acf-project/kb`) | CI sync | read-only mirror

## Repositories

| Repo | Bounded context(s) | C2 view | Owners |
| --- | --- | --- | --- |
| `org/billing-api` | `[[billing]]` | `[[c2-billing]]` | `@org/billing` |
| `org/web-app` | `[[checkout]]`, `[[account]]` | `[[c2-web-app]]` | `@org/frontend` |

## Cross-repo linking convention
- Reference notes in another repo using `[[repo-name:note-name]]` (for example `[[billing-api:ADR-001-status-field]]`).
- `acf/scripts/kb-index.sh` automatically skips `repo:note` links during single-repo local validation.
- A single ticket should modify **one** repository; cross-repo changes use a Blueprint with sequenced per-repo tickets (contract/API producer first, consumers second).

<!-- Template from the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
