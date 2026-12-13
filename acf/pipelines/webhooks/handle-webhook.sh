#!/bin/sh
# Portable POSIX sh webhook dispatcher for ACF events.
# Verifies optional HMAC-SHA256 signature (via openssl) and dispatches to configured hooks.
# Usage:
#   sh acf/pipelines/webhooks/handle-webhook.sh --event <name> [--signature <sha256=...>] --payload <file>

set -eu

EVENT=""
SIGNATURE=""
PAYLOAD=""

while [ $# -gt 0 ]; do
  case "$1" in
    --event) EVENT="${2:?--event needs a value}"; shift 2 ;;
    --signature) SIGNATURE="${2:?--signature needs a value}"; shift 2 ;;
    --payload) PAYLOAD="${2:?--payload needs a file}"; shift 2 ;;
    -h|--help)
      printf 'Usage: %s --event <name> [--signature <sha256=...>] --payload <file>\n' "$0"
      exit 0
      ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; exit 2 ;;
  esac
done

[ -n "$EVENT" ] && [ -f "$PAYLOAD" ] || { printf 'Error: --event and --payload file are required.\n' >&2; exit 2; }

# Optional HMAC-SHA256 verification when ACF_WEBHOOK_SECRET is set.
if [ -n "${ACF_WEBHOOK_SECRET:-}" ]; then
  command -v openssl >/dev/null 2>&1 || { printf 'Error: openssl required for signature check.\n' >&2; exit 1; }
  EXPECTED="sha256=$(openssl dgst -sha256 -hmac "$ACF_WEBHOOK_SECRET" "$PAYLOAD" | awk '{print $NF}')"
  if [ "$SIGNATURE" != "$EXPECTED" ]; then
    printf 'Error: invalid webhook signature.\n' >&2
    exit 1
  fi
fi

run_hook() {
  hook_name="$1"
  hook_cmd="$2"
  if [ -n "$hook_cmd" ]; then
    ACF_EVENT="$EVENT" ACF_PAYLOAD="$PAYLOAD" sh -c "$hook_cmd"
  else
    printf '[acf-webhook] Event "%s" matched %s (set %s to execute).\n' "$EVENT" "$hook_name" "$hook_name"
  fi
}

case "$EVENT" in
  issues)
    if grep -q '"acf:ready"' "$PAYLOAD"; then
      run_hook "ACF_BUILD_HOOK" "${ACF_BUILD_HOOK:-}"
    fi
    ;;
  pull_request)
    if grep -q '"merged"[[:space:]]*:[[:space:]]*true' "$PAYLOAD"; then
      run_hook "ACF_METRICS_HOOK" "${ACF_METRICS_HOOK:-sh acf/scripts/collect-metrics.sh}"
    elif grep -qE '"action"[[:space:]]*:[[:space:]]*"(opened|ready_for_review)"' "$PAYLOAD"; then
      run_hook "ACF_REVIEW_HOOK" "${ACF_REVIEW_HOOK:-}"
    fi
    ;;
  issue_comment)
    if grep -q '"/acf probe' "$PAYLOAD"; then
      run_hook "ACF_PROBE_HOOK" "${ACF_PROBE_HOOK:-}"
    elif grep -q '"/acf sync' "$PAYLOAD"; then
      run_hook "ACF_SYNC_HOOK" "${ACF_SYNC_HOOK:-}"
    elif grep -q '"/acf approve' "$PAYLOAD"; then
      run_hook "ACF_APPROVE_HOOK" "${ACF_APPROVE_HOOK:-}"
    fi
    ;;
  *)
    printf '[acf-webhook] Ignored event: %s\n' "$EVENT"
    ;;
esac
