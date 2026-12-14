#!/bin/sh
# Standalone or pre-push local ACF pipeline (works with zero CI / offline).
# Runs:
#   1. Knowledge base wikilink check (acf/scripts/kb-index.sh --check)
#   2. Project checks (tests/lint/build) from acf-project/local-checks.sh or --check-cmd
#   3. Optional budget check (--pr-body <file>)
#   4. Optional blind review command (ACF_BLIND_REVIEW_CMD)
#   5. Optional local metrics append (--record-metrics)
#
# Usage:
#   sh acf/scripts/local-pipeline.sh [--check-cmd "npm test"] [--pr-body pr.md] [--record-metrics]
#   sh acf/scripts/local-pipeline.sh --install-hook

set -eu

CHECK_CMD=""
PR_BODY=""
RECORD_METRICS=0
INSTALL_HOOK=0
JOB_TYPE="build-from-spec"
TOKENS="0"
COST="0.00"
BUDGET="3.00"
REWORK="0"
APPROVED="true"

while [ $# -gt 0 ]; do
  case "$1" in
    --check-cmd) CHECK_CMD="${2:?--check-cmd needs a command}"; shift 2 ;;
    --pr-body) PR_BODY="${2:?--pr-body needs a file}"; shift 2 ;;
    --record-metrics) RECORD_METRICS=1; shift ;;
    --install-hook) INSTALL_HOOK=1; shift ;;
    --job-type) JOB_TYPE="${2:?--job-type needs a value}"; shift 2 ;;
    --tokens) TOKENS="${2:?--tokens needs a number}"; shift 2 ;;
    --cost) COST="${2:?--cost needs a number}"; shift 2 ;;
    --budget) BUDGET="${2:?--budget needs a number}"; shift 2 ;;
    --rework) REWORK="${2:?--rework needs a number}"; shift 2 ;;
    --approved) APPROVED="${2:?--approved needs true|false}"; shift 2 ;;
    -h|--help)
      printf 'Usage: %s [--check-cmd <cmd>] [--pr-body <file>] [--record-metrics --job-type <t> --tokens <n> --cost <usd> --budget <usd>]\n' "$0"
      printf '       %s --install-hook\n' "$0"
      exit 0
      ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; exit 2 ;;
  esac
done

say() { printf '[acf-local] %s\n' "$*"; }

if [ "$INSTALL_HOOK" -eq 1 ]; then
  [ -d ".git/hooks" ] || { printf 'Error: .git/hooks not found. Run from a Git repository root.\n' >&2; exit 1; }
  HOOK=".git/hooks/pre-push"
  if [ -f "$HOOK" ] && grep -q 'acf/scripts/local-pipeline.sh' "$HOOK"; then
    say "pre-push hook already calls acf/scripts/local-pipeline.sh."
    exit 0
  fi
  if [ ! -f "$HOOK" ]; then
    printf '#!/bin/sh\nset -eu\n' > "$HOOK"
  fi
  printf '\n# ACF local pipeline\nsh acf/scripts/local-pipeline.sh\n' >> "$HOOK"
  chmod +x "$HOOK"
  say "Installed pre-push hook at $HOOK."
  exit 0
fi

# 1. Knowledge base check
if [ -d "acf-project/kb" ] && [ -f "acf/scripts/kb-index.sh" ]; then
  say "1/4 Checking knowledge base links..."
  sh acf/scripts/kb-index.sh --check
else
  say "1/4 Skipping KB check (acf-project/kb not found)."
fi

# 2. Project checks (tests, lint, typecheck)
if [ -n "$CHECK_CMD" ]; then
  say "2/4 Running project checks: $CHECK_CMD"
  sh -c "$CHECK_CMD"
elif [ -f "acf-project/local-checks.sh" ]; then
  say "2/4 Running acf-project/local-checks.sh..."
  sh acf-project/local-checks.sh
else
  say "2/4 No local checks configured (create acf-project/local-checks.sh or pass --check-cmd)."
fi

# 3. Budget check (if PR body file given)
if [ -n "$PR_BODY" ] && [ -f "$PR_BODY" ]; then
  say "3/4 Checking ticket budget..."
  sh acf/scripts/collect-metrics.sh --check-budget "$PR_BODY"
else
  say "3/4 Skipping PR budget check (pass --pr-body <file> to check)."
fi

# 4. Optional local blind review
if [ -n "${ACF_BLIND_REVIEW_CMD:-}" ]; then
  say "4/4 Running local blind review..."
  sh -c "$ACF_BLIND_REVIEW_CMD"
else
  say "4/4 Skipping automated blind review (set ACF_BLIND_REVIEW_CMD or run acf/skills/blind-review.md in a fresh session)."
fi

# 5. Optional local metrics append (no GitHub/CI needed)
if [ "$RECORD_METRICS" -eq 1 ]; then
  say "Recording local task metrics to acf-project/metrics.md..."
  sh acf/scripts/collect-metrics.sh --local \
    --job-type "$JOB_TYPE" \
    --tokens "$TOKENS" \
    --cost "$COST" \
    --budget "$BUDGET" \
    --rework "$REWORK" \
    --approved "$APPROVED"
fi

say "Local pipeline passed."
