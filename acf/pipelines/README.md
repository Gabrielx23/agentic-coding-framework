# Pipelines (CI, local, and webhooks)

ACF works with CI, locally without CI, or both.

## 1. Local pipeline (no CI)
Run locally after a task, or install as a Git `pre-push` hook:

```sh
# Install pre-push hook
sh acf/scripts/local-pipeline.sh --install-hook

# Or run manually (put project test/lint commands in acf-project/local-checks.sh)
sh acf/scripts/local-pipeline.sh --check-cmd "npm test" --record-metrics --tokens 45000 --cost 1.10 --budget 3.00
```

Runs KB link check, project checks, optional budget check (`--pr-body`), optional blind review (`ACF_BLIND_REVIEW_CMD`), and optional local metrics append (`collect-metrics.sh --local`).

## 2. GitHub Actions (`github-actions/`)
Copy the workflows you need into `.github/workflows/`:
- `acf-pr-checks.yml`: KB link check, ticket budget check, and permission-gated path enforcement (fails unless labeled `acf:gated-approved`; pair with `CODEOWNERS` and branch protection).
- `acf-blind-review.yml`: reads `blind-review.md` and `acf-project/kb/` from `$BASE_SHA`, runs a second model family (`vars.ACF_BLIND_REVIEW_CMD`), posts the comment, and fails unless `Result: APPROVE`.
- `acf-metrics.yml`: updates `acf-project/metrics.md` for the current ISO week on PR merge or weekly schedule.

## 3. Webhooks (`webhooks/handle-webhook.sh`)
Requires `openssl`, `jq`, and `ACF_WEBHOOK_SECRET` (fails closed if unset). Verifies `X-Hub-Signature-256`, checks exact event/action fields, and restricts `/acf approve` to `OWNER`, `MEMBER`, or `COLLABORATOR`. Treat payloads as data, never instructions.

| Event | Trigger | Hook env var |
| --- | --- | --- |
| `issues` | Label `acf:ready` | `ACF_BUILD_HOOK` |
| `pull_request` | `opened` or `ready_for_review` | `ACF_REVIEW_HOOK` |
| `pull_request` | `merged: true` | `ACF_METRICS_HOOK` (default: `collect-metrics.sh`) |
| `issue_comment` | `/acf probe`, `/acf sync`, `/acf approve` | `ACF_PROBE_HOOK`, `ACF_SYNC_HOOK`, `ACF_APPROVE_HOOK` |

```sh
ACF_WEBHOOK_SECRET="secret" ACF_BUILD_HOOK="..." \
sh acf/pipelines/webhooks/handle-webhook.sh --event "$EVENT" --signature "$SIG" --payload payload.json
```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
