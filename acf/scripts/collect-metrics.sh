#!/bin/sh
# ACF metrics & budget tool (zero dependencies beyond POSIX sh; gh only needed for GitHub PR mode).
# Modes:
#   CI / GitHub:  sh acf/scripts/collect-metrics.sh [--since YYYY-MM-DD | --all] [--dry-run]
#   Local-only:   sh acf/scripts/collect-metrics.sh --local --job-type build-from-spec --tokens 45000 --cost 1.20 --budget 3.00
#   Budget check: sh acf/scripts/collect-metrics.sh --check-budget [--strict] [pr-body.md]

set -eu

METRICS_FILE="acf-project/metrics.md"
SINCE=""
ALL_TIME=0
DRY_RUN=0
LIMIT=100
LOCAL_MODE=0
CHECK_BUDGET=0
STRICT_BUDGET=0
BUDGET_FILE=""
JOB_TYPE="build-from-spec"
TOKENS="0"
COST="0.00"
BUDGET="3.00"
REWORK="0"
APPROVED="true"

while [ $# -gt 0 ]; do
  case "$1" in
    --since) SINCE="${2:?--since needs YYYY-MM-DD}"; shift 2 ;;
    --all) ALL_TIME=1; shift ;;
    --metrics-file) METRICS_FILE="${2:?--metrics-file needs a path}"; shift 2 ;;
    --limit) LIMIT="${2:?--limit needs a number}"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    --local) LOCAL_MODE=1; shift ;;
    --check-budget)
      CHECK_BUDGET=1; shift
      if [ $# -gt 0 ] && [ -f "$1" ]; then BUDGET_FILE="$1"; shift; fi
      ;;
    --strict) STRICT_BUDGET=1; shift ;;
    --job-type) JOB_TYPE="${2:?--job-type needs a value}"; shift 2 ;;
    --tokens) TOKENS="${2:?--tokens needs a number}"; shift 2 ;;
    --cost) COST="${2:?--cost needs a number}"; shift 2 ;;
    --budget) BUDGET="${2:?--budget needs a number}"; shift 2 ;;
    --rework) REWORK="${2:?--rework needs a number}"; shift 2 ;;
    --approved) APPROVED="${2:?--approved needs true|false}"; shift 2 ;;
    -h|--help)
      printf 'Usage: %s [--since YYYY-MM-DD] [--dry-run]\n' "$0"
      printf '       %s --local [--job-type <t>] [--tokens <n>] [--cost <usd>] [--budget <usd>]\n' "$0"
      printf '       %s --check-budget [pr-body.md]\n' "$0"
      exit 0
      ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; exit 2 ;;
  esac
done

# Mode 1: Validate <!-- acf-metrics --> block and ticket budget limit.
if [ "$CHECK_BUDGET" -eq 1 ]; then
  if [ -n "$BUDGET_FILE" ]; then BODY=$(cat "$BUDGET_FILE"); else BODY=$(cat); fi
  if ! printf '%s' "$BODY" | grep -q '<!-- acf-metrics'; then
    printf 'Error: PR body is missing the <!-- acf-metrics ... --> block.\n' >&2
    exit 1
  fi
  extract() {
    printf '%s\n' "$BODY" | awk -v k="$1" '
      /<!-- acf-metrics/ { in_blk=1; next }
      in_blk && /-->/ { exit }
      in_blk && $0 ~ ("^[[:space:]]*" k ":") {
        sub("^[[:space:]]*" k ":[[:space:]]*", ""); gsub(/[[:space:]]+$/, ""); print; exit
      }
    '
  }
  C=$(extract "cost_usd")
  B=$(extract "budget_usd")
  T=$(extract "tokens_used")
  if [ -z "$C" ] || [ "$C" = "unmetered" ] || [ "$C" = "n/a" ] || [ -z "$B" ] || [ "$B" = "unmetered" ] || [ "$B" = "n/a" ]; then
    if [ "$STRICT_BUDGET" -eq 1 ]; then
      printf 'Error: cost_usd and budget_usd are required in --strict mode.\n' >&2
      exit 1
    fi
    printf 'Budget check skipped: unmetered interactive session (never guess token/cost numbers).\n'
    exit 0
  fi
  RES=$(awk -v c="$C" -v b="$B" 'BEGIN { if (b<=0) print "invalid"; else if (c/b > 1.0) print "over"; else if (c/b >= 0.75) print "warn"; else print "ok" }')
  case "$RES" in
    ok)   printf 'Budget OK: $%s / $%s (%s tokens).\n' "$C" "$B" "${T:-?}"; exit 0 ;;
    warn) printf 'Budget WARNING (>=75%%): $%s / $%s (%s tokens).\n' "$C" "$B" "${T:-?}"; exit 0 ;;
    over) printf 'Budget EXCEEDED: $%s > $%s (%s tokens). Human approval required.\n' "$C" "$B" "${T:-?}" >&2; exit 1 ;;
    *)    printf 'Error: invalid budget_usd (%s).\n' "$B" >&2; exit 1 ;;
  esac
fi

WEEK=$(date -u +%G-W%V)
ensure_header() {
  if [ ! -f "$METRICS_FILE" ]; then
    mkdir -p "$(dirname "$METRICS_FILE")"
    printf '# Framework metrics\n\n| Week | Job type | PRs merged | First-pass approval rate | Avg rework cycles | Review escape rate | Median cycle time (h) | Avg tokens / PR | Avg cost (USD) | Budget breaches | Autonomy level |\n| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |\n' > "$METRICS_FILE"
  fi
}

# Mode 2: Local-only task append (no gh/CI needed).
if [ "$LOCAL_MODE" -eq 1 ]; then
  BREACH=$(awk -v c="$COST" -v b="$BUDGET" 'BEGIN { print (b > 0 && c > b) ? 1 : 0 }')
  FPA="0%"; [ "$APPROVED" = "true" ] && FPA="100%"
  ROW="| $WEEK | $JOB_TYPE (local) | 1 | $FPA | $REWORK | - | - | $TOKENS | $COST | $BREACH | 1 |"
  if [ "$DRY_RUN" -eq 1 ]; then
    printf 'Dry run — local row to append to %s:\n%s\n' "$METRICS_FILE" "$ROW"
    exit 0
  fi
  ensure_header
  printf '%s\n' "$ROW" >> "$METRICS_FILE"
  printf 'Appended local metrics row to %s.\n' "$METRICS_FILE"
  exit 0
fi

# Mode 3: GitHub PR aggregation (defaults to Monday of the current ISO week unless --since or --all is set).
command -v gh >/dev/null 2>&1 || { printf 'Error: gh CLI is required (or pass --local for offline mode).\n' >&2; exit 1; }
TMP=$(mktemp -d 2>/dev/null || mktemp -d -t acf-metrics)
trap 'rm -rf "$TMP"' EXIT INT TERM

if [ -z "$SINCE" ] && [ "$ALL_TIME" -eq 0 ]; then
  DOW=$(date -u +%u)
  OFFSET=$((DOW - 1))
  SINCE=$(date -u -d "-${OFFSET} days" +%Y-%m-%d 2>/dev/null || date -u -v-"${OFFSET}"d +%Y-%m-%d)
fi

QUERY="is:merged"
[ -n "$SINCE" ] && QUERY="$QUERY merged:>=$SINCE"

gh pr list --state merged --search "$QUERY" --limit "$LIMIT" \
  --json number,createdAt,mergedAt,body \
  --jq '.[] | [.number, .createdAt, .mergedAt, (.body // "" | gsub("\r"; "") | gsub("\n"; "\\n"))] | @tsv' \
  > "$TMP/prs.tsv"

[ -s "$TMP/prs.tsv" ] || { printf 'No merged PRs found for query "%s".\n' "$QUERY"; exit 0; }

awk -F '\t' -v week="$WEEK" '
function parse_field(body, key,    pat, s) {
  pat = key ":[[:space:]]*[^\\\\]*"
  if (match(body, pat)) {
    s = substr(body, RSTART, RLENGTH); sub("^" key ":[[:space:]]*", "", s); gsub(/[[:space:]]+$/, "", s); return s
  }
  return ""
}
{
  body = $4
  if (index(body, "acf-metrics") == 0) next
  jt = parse_field(body, "job_type"); if (jt == "") jt = "build-from-spec"
  tokens = parse_field(body, "tokens_used") + 0
  cost = parse_field(body, "cost_usd") + 0
  budget = parse_field(body, "budget_usd") + 0
  rework = parse_field(body, "rework_cycles") + 0
  fpa = parse_field(body, "first_pass_approved")
  count[jt]++; sum_tokens[jt] += tokens; sum_cost[jt] += cost; sum_rework[jt] += rework
  if (fpa == "true") sum_fpa[jt]++
  if (budget > 0 && cost > budget) breaches[jt]++
}
END {
  for (jt in count) {
    n = count[jt]
    printf "| %s | %s | %d | %.0f%% | %.1f | - | - | %.0f | %.2f | %d | 1 |\n", \
      week, jt, n, (sum_fpa[jt]/n)*100, sum_rework[jt]/n, sum_tokens[jt]/n, sum_cost[jt]/n, breaches[jt]+0
  }
}
' "$TMP/prs.tsv" | sort > "$TMP/rows.md"

[ -s "$TMP/rows.md" ] || { printf 'No merged PRs contained an <!-- acf-metrics ... --> block.\n'; exit 0; }
if [ "$DRY_RUN" -eq 1 ]; then printf 'Dry run — rows to append to %s:\n' "$METRICS_FILE"; cat "$TMP/rows.md"; exit 0; fi

ensure_header
grep -v "^| $WEEK |" "$METRICS_FILE" > "$TMP/metrics.next" || true
cat "$TMP/rows.md" >> "$TMP/metrics.next"
mv "$TMP/metrics.next" "$METRICS_FILE"
printf 'Updated %s for week %s.\n' "$METRICS_FILE" "$WEEK"
