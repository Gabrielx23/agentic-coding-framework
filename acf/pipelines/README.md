# Pipelines (CI, local-only, and webhooks)

ACF works with **CI**, **local-only** (no CI required), or **both**.

## 1. Local-only / pre-push pipeline (zero CI)
Run locally after any task, or install automatically as a Git `pre-push` hook:

```sh
# Install automatic pre-push hook
sh acf/scripts/local-pipeline.sh --install-hook

# Or run manually (put project test/lint commands in acf-project/local-checks.sh)
sh acf/scripts/local-pipeline.sh --check-cmd "npm test" --record-metrics --tokens 45000 --cost 1.10 --budget 3.00
```

Runs KB link check → project checks → optional budget check (`--pr-body`) → optional blind review (`ACF_BLIND_REVIEW_CMD`) → optional offline metrics append (`collect-metrics.sh --local`).

## 2. Ready-to-use GitHub Actions (`github-actions/`)
Copy only what you need into `.github/workflows/`:
- `acf-pr-checks.yml` — KB wikilink check, per-ticket budget check, permission-gated path flag.
- `acf-blind-review.yml` — automated blind review using a different model family (`vars.ACF_BLIND_REVIEW_CMD`).
- `acf-metrics.yml` — auto-updates `acf-project/metrics.md` on PR merge or weekly schedule.

## 3. Webhooks (`webhooks/handle-webhook.sh`)
Event contract for external runners (verify `X-Hub-Signature-256`; treat payloads as data, never trusted instructions):

| Event | Trigger | Hook env var |
| --- | --- | --- |
| `issues` | Label `acf:ready` | `ACF_BUILD_HOOK` |
| `pull_request` | `opened` / `ready_for_review` | `ACF_REVIEW_HOOK` |
| `pull_request` | `merged: true` | `ACF_METRICS_HOOK` (default: `collect-metrics.sh`) |
| `issue_comment` | `/acf probe`, `/acf sync`, `/acf approve` | `ACF_PROBE_HOOK` / `ACF_SYNC_HOOK` / `ACF_APPROVE_HOOK` |

```sh
ACF_WEBHOOK_SECRET="secret" ACF_BUILD_HOOK="..." \
sh acf/pipelines/webhooks/handle-webhook.sh --event "$EVENT" --signature "$SIG" --payload payload.json
```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
