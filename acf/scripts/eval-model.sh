#!/bin/sh
# Run a reproducible benchmark comparing models or ACF configs/branches over acf-project/evaluation-set/.
# Checks out each case's `base_commit` in an isolated `git worktree` when present.
#
# Runner contract (env ACF_EVAL_RUNNER):
#   Receives: ACF_MODEL, ACF_CASE, ACF_WORKDIR (isolated worktree or repo root), ACF_CONFIG_REF
#   Prints one tab-separated line to stdout:
#     <pass:0|1>	<guardrails:0|1>	<tokens>	<cost_usd>	<seconds>
#
# Usage:
#   ACF_EVAL_RUNNER="./runner.sh" sh acf/scripts/eval-model.sh \
#     --baseline claude-sonnet --candidate gemini-2.5-pro \
#     [--baseline-ref main] [--candidate-ref HEAD] [--eval-dir acf-project/evaluation-set] [--out report.md] [--dry-run]

set -eu

BASELINE=""
CANDIDATE=""
BASELINE_REF=""
CANDIDATE_REF=""
EVAL_DIR="acf-project/evaluation-set"
OUT_FILE=""
DRY_RUN=0

while [ $# -gt 0 ]; do
  case "$1" in
    --baseline) BASELINE="${2:?--baseline needs a model}"; shift 2 ;;
    --candidate) CANDIDATE="${2:?--candidate needs a model}"; shift 2 ;;
    --baseline-ref) BASELINE_REF="${2:?--baseline-ref needs a git ref}"; shift 2 ;;
    --candidate-ref) CANDIDATE_REF="${2:?--candidate-ref needs a git ref}"; shift 2 ;;
    --eval-dir) EVAL_DIR="${2:?--eval-dir needs a directory}"; shift 2 ;;
    --out) OUT_FILE="${2:?--out needs a file path}"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help)
      printf 'Usage: %s --baseline <model> --candidate <model> [--baseline-ref <ref>] [--candidate-ref <ref>] [--eval-dir <dir>] [--out <file>] [--dry-run]\n' "$0"
      exit 0
      ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; exit 2 ;;
  esac
done

[ -n "$BASELINE" ] && [ -n "$CANDIDATE" ] || { printf 'Error: --baseline and --candidate are required.\n' >&2; exit 2; }
[ -d "$EVAL_DIR" ] || { printf 'Error: eval directory not found: %s\n' "$EVAL_DIR" >&2; exit 1; }

TMP=$(mktemp -d 2>/dev/null || mktemp -d -t acf-eval)
cleanup() {
  if [ -d "$TMP/wt" ]; then
    git worktree remove --force "$TMP/wt" 2>/dev/null || rm -rf "$TMP/wt"
  fi
  rm -rf "$TMP"
}
trap cleanup EXIT INT TERM

find "$EVAL_DIR" -maxdepth 1 -type f -name '*.md' | sort > "$TMP/cases.txt"
CASE_COUNT=$(wc -l < "$TMP/cases.txt" | tr -d ' ')

if [ "$CASE_COUNT" -eq 0 ]; then
  printf 'No evaluation cases (*.md) found in %s.\n' "$EVAL_DIR" >&2
  exit 1
fi

extract_sha() {
  awk '
    NR==1 && $0=="---" { in_fm=1; next }
    in_fm && $0=="---" { exit }
    in_fm && /^base_commit:/ {
      sub(/^base_commit:[[:space:]]*/, "")
      sub(/[[:space:]]+#.*$/, "")
      gsub(/^["'\'']|["'\'']$/, "")
      print; exit
    }
  ' "$1"
}

if [ "$DRY_RUN" -eq 1 ]; then
  printf 'Dry run: %s cases in %s (%s%s vs %s%s)\n' \
    "$CASE_COUNT" "$EVAL_DIR" \
    "$BASELINE" "${BASELINE_REF:+@$BASELINE_REF}" \
    "$CANDIDATE" "${CANDIDATE_REF:+@$CANDIDATE_REF}"
  while IFS= read -r c; do
    sha=$(extract_sha "$c")
    printf '  - %s (base_commit: %s)\n' "$c" "${sha:-current}"
  done < "$TMP/cases.txt"
  exit 0
fi

[ -n "${ACF_EVAL_RUNNER:-}" ] || {
  printf 'Error: set ACF_EVAL_RUNNER (receives ACF_MODEL, ACF_CASE, ACF_WORKDIR, ACF_CONFIG_REF).\n' >&2
  exit 1
}

run_case() {
  model="$1"
  case_file="$2"
  cfg_ref="$3"
  sha=$(extract_sha "$case_file")
  workdir=$(pwd)

  if [ -n "$sha" ] && [ "$sha" != "<git-sha>" ] && git rev-parse --verify "${sha}^{commit}" >/dev/null 2>&1; then
    git worktree remove --force "$TMP/wt" 2>/dev/null || true
    git worktree add --detach "$TMP/wt" "$sha" >/dev/null 2>&1
    workdir="$TMP/wt"
  fi

  ACF_MODEL="$model" ACF_CASE="$case_file" ACF_WORKDIR="$workdir" ACF_CONFIG_REF="$cfg_ref" \
    sh -c "$ACF_EVAL_RUNNER"

  if [ "$workdir" = "$TMP/wt" ]; then
    git worktree remove --force "$TMP/wt" >/dev/null 2>&1 || true
  fi
}

TODAY=$(date -u +%Y-%m-%d)
{
  printf '# Model & config evaluation report\n\n'
  printf -- '- **Date:** %s\n' "$TODAY"
  printf -- '- **Baseline:** `%s`%s\n' "$BASELINE" "${BASELINE_REF:+ (ref: \`$BASELINE_REF\`)}"
  printf -- '- **Candidate:** `%s`%s\n' "$CANDIDATE" "${CANDIDATE_REF:+ (ref: \`$CANDIDATE_REF\`)}"
  printf -- '- **Cases:** %s\n\n' "$CASE_COUNT"
  printf '| Case | Base SHA | Baseline (pass/guard/tok/$/s) | Candidate (pass/guard/tok/$/s) |\n'
  printf '| --- | --- | --- | --- |\n'

  while IFS= read -r c; do
    [ -n "$c" ] || continue
    name=$(basename "$c" .md)
    sha=$(extract_sha "$c")
    b_res=$(run_case "$BASELINE" "$c" "$BASELINE_REF" | tr '\t' '/')
    c_res=$(run_case "$CANDIDATE" "$c" "$CANDIDATE_REF" | tr '\t' '/')
    printf '| `%s` | `%s` | %s | %s |\n' "$name" "${sha:-HEAD}" "$b_res" "$c_res"
  done < "$TMP/cases.txt"

  printf '\n## Next step\nReview results and follow `acf/templates/model-transition.md` if GO or CANARY ONLY.\n'
} > "$TMP/report.md"

if [ -n "$OUT_FILE" ]; then
  cp "$TMP/report.md" "$OUT_FILE"
  printf 'Wrote evaluation report to %s.\n' "$OUT_FILE"
else
  cat "$TMP/report.md"
fi
