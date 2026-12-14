#!/bin/sh
# Migrate a v0.1.0 acf-project/ layout to the v0.2.0 OKF knowledge base layout (acf-project/kb/).
# Non-destructive: never overwrites an existing target file; supports --dry-run.
# Usage:
#   sh acf/scripts/migrate-v0.2.sh [--dir .] [--dry-run]

set -eu

DIR="."
DRY_RUN=0

while [ $# -gt 0 ]; do
  case "$1" in
    --dir) DIR="${2:?--dir needs a path}"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help)
      printf 'Usage: %s [--dir <project-root>] [--dry-run]\n' "$0"
      exit 0
      ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; exit 2 ;;
  esac
done

PROJ="$DIR/acf-project"
KB="$PROJ/kb"
TODAY=$(date -u +%Y-%m-%d)

[ -d "$PROJ" ] || { printf 'Error: %s not found.\n' "$PROJ" >&2; exit 1; }

migrate_dir() {
  old_rel="$1"
  new_rel="$2"
  note_type="$3"
  src_dir="$PROJ/$old_rel"
  dst_dir="$KB/$new_rel"

  [ -d "$src_dir" ] || return 0
  [ "$DRY_RUN" -eq 1 ] || mkdir -p "$dst_dir"

  for f in "$src_dir"/*.md; do
    [ -f "$f" ] || continue
    base=$(basename "$f")
    slug=$(basename "$f" .md)
    target="$dst_dir/$base"

    if [ -e "$target" ]; then
      printf '  [skip] %s already exists\n' "$target"
      continue
    fi

    if [ "$DRY_RUN" -eq 1 ]; then
      printf '  [dry run] move %s -> %s (type: %s)\n' "$f" "$target" "$note_type"
      continue
    fi

    first_line=$(head -n 1 "$f" || true)
    if [ "$first_line" = "---" ]; then
      cp "$f" "$target"
    else
      {
        printf -- '---\n'
        printf 'id: %s\n' "$slug"
        printf 'type: %s\n' "$note_type"
        printf 'status: unconfirmed\n'
        printf 'approver: pending\n'
        printf 'tags: [%s]\n' "$note_type"
        printf 'updated: %s\n' "$TODAY"
        printf -- '---\n\n'
        cat "$f"
      } > "$target"
    fi
    rm -f "$f"
    printf '  [migrated] %s -> %s\n' "$f" "$target"
  done

  # Remove old directory if now empty (or only .gitkeep).
  if [ "$DRY_RUN" -eq 0 ]; then
    rm -f "$src_dir/.gitkeep"
    rmdir "$src_dir" 2>/dev/null || true
  fi
}

printf 'ACF v0.1.0 -> v0.2.0 migration (%s)\n' "$PROJ"
[ "$DRY_RUN" -eq 1 ] && printf 'Mode: dry run (no changes)\n'

migrate_dir "ubiquitous-language" "language" "language"
migrate_dir "adr" "decisions" "decision"
migrate_dir "architecture" "architecture" "architecture"

if [ "$DRY_RUN" -eq 0 ] && [ -x "$DIR/acf/scripts/kb-index.sh" ]; then
  sh "$DIR/acf/scripts/kb-index.sh" --kb-dir "$KB" || true
fi

printf 'Migration complete.\n'
