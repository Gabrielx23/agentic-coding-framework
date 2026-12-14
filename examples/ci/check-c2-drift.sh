#!/bin/sh
# Copy-pasteable C2 architecture drift check (Docker Compose + Terraform vs acf-project/kb/architecture/c2-*.md).
# Flags services in docker-compose*.yml or data/service resources in *.tf that are not mentioned in your C2 views.
# Usage:
#   sh examples/ci/check-c2-drift.sh [--dir .] [--c2-dir acf-project/kb/architecture]

set -eu

DIR="."
C2_DIR="acf-project/kb/architecture"

while [ $# -gt 0 ]; do
  case "$1" in
    --dir) DIR="${2:?--dir needs a path}"; shift 2 ;;
    --c2-dir) C2_DIR="${2:?--c2-dir needs a path}"; shift 2 ;;
    -h|--help)
      printf 'Usage: %s [--dir <repo-root>] [--c2-dir <path>]\n' "$0"
      exit 0
      ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; exit 2 ;;
  esac
done

C2_FILES=$(find "$DIR/$C2_DIR" -maxdepth 1 -type f -name 'c2-*.md' 2>/dev/null || true)
if [ -z "$C2_FILES" ]; then
  printf 'No c2-*.md files found in %s/%s. Run acf/skills/architecture-view.md first.\n' "$DIR" "$C2_DIR" >&2
  exit 1
fi

TMP=$(mktemp -d 2>/dev/null || mktemp -d -t acf-c2)
trap 'rm -rf "$TMP"' EXIT INT TERM

# Combine all C2 text (lowercased) for simple matching against service/resource names.
cat $C2_FILES | tr '[:upper:]' '[:lower:]' > "$TMP/c2.txt"
DRIFT=0

# 1. Check docker-compose*.yml services
for dc in "$DIR"/docker-compose*.yml "$DIR"/docker-compose*.yaml "$DIR"/compose*.yml "$DIR"/compose*.yaml; do
  [ -f "$dc" ] || continue
  services=$(awk '
    /^services:[[:space:]]*$/ { in_svc=1; next }
    in_svc && /^[^[:space:]#]/ { in_svc=0 }
    in_svc && /^  [a-zA-Z0-9_-]+:[[:space:]]*$/ {
      sub(/^  /, ""); sub(/:.*/, ""); print
    }
  ' "$dc")
  for svc in $services; do
    low=$(printf '%s' "$svc" | tr '[:upper:]' '[:lower:]')
    if ! grep -q "$low" "$TMP/c2.txt"; then
      printf 'C2 drift: docker-compose service "%s" (%s) is not documented in %s/c2-*.md\n' "$svc" "$dc" "$C2_DIR" >&2
      DRIFT=1
    fi
  done
done

# 2. Check Terraform top-level compute/datastore/queue resources
tf_files=$(find "$DIR" -maxdepth 3 -type f -name '*.tf' ! -path '*/.terraform/*' 2>/dev/null || true)
for tf in $tf_files; do
  [ -f "$tf" ] || continue
  resources=$(awk '
    /^resource[[:space:]]+"(aws_db_instance|aws_rds_cluster|aws_sqs_queue|aws_sns_topic|aws_ecs_service|aws_lambda_function|google_sql_database_instance|google_cloud_run_service|google_pubsub_topic|azurerm_postgresql_flexible_server|azurerm_container_app)"[[:space:]]+"/ {
      gsub(/"/, "", $3); print $2 ":" $3
    }
  ' "$tf")
  for res in $resources; do
    name=${res#*:}
    low=$(printf '%s' "$name" | tr '[:upper:]' '[:lower:]')
    if ! grep -q "$low" "$TMP/c2.txt"; then
      printf 'C2 drift: Terraform resource "%s" (%s) is not documented in %s/c2-*.md\n' "$res" "$tf" "$C2_DIR" >&2
      DRIFT=1
    fi
  done
done

if [ "$DRIFT" -eq 1 ]; then
  printf 'Update acf-project/kb/architecture/c2-*.md (via acf/skills/architecture-view.md) or remove the undeclared service.\n' >&2
  exit 1
fi

printf 'C2 drift check passed.\n'
