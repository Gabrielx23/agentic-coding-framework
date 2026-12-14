#!/bin/sh
# Portable POSIX sh webhook dispatcher for ACF events.
# Requires: openssl, jq, and ACF_WEBHOOK_SECRET (fails closed if unset).
# Usage:
#   ACF_WEBHOOK_SECRET="..." sh acf/pipelines/webhooks/handle-webhook.sh \
#     --event <name> --signature <sha256=...> --payload <file>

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
      printf 'Usage: ACF_WEBHOOK_SECRET=... %s --event <name> --signature <sha256=...> --payload <file>\n' "$0"
      exit 0
      ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; exit 2 ;;
  esac
done

[ -n "$EVENT" ] && [ -f "$PAYLOAD" ] || { printf 'Error: --event and --payload file are required.\n' >&2; exit 2; }
[ -n "${ACF_WEBHOOK_SECRET:-}" ] || { printf 'Error: ACF_WEBHOOK_SECRET must be set (refusing unauthenticated webhook).\n' >&2; exit 1; }
[ -n "$SIGNATURE" ] || { printf 'Error: --signature is required.\n' >&2; exit 1; }

command -v openssl >/dev/null 2>&1 || { printf 'Error: openssl is required for signature verification.\n' >&2; exit 1; }
command -v jq >/dev/null 2>&1 || { printf 'Error: jq is required to parse webhook payloads safely.\n' >&2; exit 1; }

# Verify HMAC-SHA256 signature before parsing the payload.
EXPECTED="sha256=$(openssl dgst -sha256 -hmac "$ACF_WEBHOOK_SECRET" "$PAYLOAD" | awk '{print $NF}')"
if [ "$SIGNATURE" != "$EXPECTED" ]; then
  printf 'Error: invalid webhook signature.\n' >&2
  exit 1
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

ACTION=$(jq -r '.action // ""' "$PAYLOAD")

case "$EVENT" in
  issues)
    LABEL=$(jq -r '.label.name // ""' "$PAYLOAD")
    if [ "$ACTION" = "labeled" ] && [ "$LABEL" = "acf:ready" ]; then
      run_hook "ACF_BUILD_HOOK" "${ACF_BUILD_HOOK:-}"
    fi
    ;;
  pull_request)
    MERGED=$(jq -r '.pull_request.merged // false' "$PAYLOAD")
    DRAFT=$(jq -r '.pull_request.draft // false' "$PAYLOAD")
    if [ "$ACTION" = "closed" ] && [ "$MERGED" = "true" ]; then
      run_hook "ACF_METRICS_HOOK" "${ACF_METRICS_HOOK:-sh acf/scripts/collect-metrics.sh}"
    elif [ "$DRAFT" != "true" ] && { [ "$ACTION" = "opened" ] || [ "$ACTION" = "ready_for_review" ]; }; then
      run_hook "ACF_REVIEW_HOOK" "${ACF_REVIEW_HOOK:-}"
    fi
    ;;
  issue_comment)
    [ "$ACTION" = "created" ] || exit 0
    BODY=$(jq -r '.comment.body // ""' "$PAYLOAD")
    ASSOC=$(jq -r '.comment.author_association // ""' "$PAYLOAD")
    case "$BODY" in
      "/acf probe"*)
        run_hook "ACF_PROBE_HOOK" "${ACF_PROBE_HOOK:-}"
        ;;
      "/acf sync"*)
        run_hook "ACF_SYNC_HOOK" "${ACF_SYNC_HOOK:-}"
        ;;
      "/acf approve"*)
        case "$ASSOC" in
          OWNER|MEMBER|COLLABORATOR)
            run_hook "ACF_APPROVE_HOOK" "${ACF_APPROVE_HOOK:-}"
            ;;
          *)
            printf 'Error: /acf approve denied for author_association "%s" (requires OWNER, MEMBER, or COLLABORATOR).\n' "$ASSOC" >&2
            exit 1
            ;;
        esac
        ;;
    esac
    ;;
  *)
    printf '[acf-webhook] Ignored event: %s\n' "$EVENT"
    ;;
esac
