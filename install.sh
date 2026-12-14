#!/bin/sh
# Agentic Coding Framework (ACF) installer
# Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0)
# https://github.com/Gabrielx23/agentic-coding-framework
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/Gabrielx23/agentic-coding-framework/main/install.sh | sh
#   curl -fsSL .../install.sh | sh -s -- --ref v0.2.0 --profile brownfield --dir ./my-project
#
# Rules:
#   acf/          framework files. Installed, or replaced on upgrade.
#   acf-project/  project-owned files. Created only if missing. Never overwritten.
#   AGENTS.md     root rules. Created only if missing. Never overwritten.

set -eu

REPO="Gabrielx23/agentic-coding-framework"
REF="main"
DIR="."
PROFILE=""
FULL=0
DRY_RUN=0
YES=0

usage() {
  cat <<'EOF'
ACF installer

Options:
  --ref <tag|branch>         Version to install (default: main). Example: v0.2.0
  --profile <greenfield|brownfield>
                             Project profile (auto-detected or prompted if omitted)
  --dir <path>               Project directory (default: current directory)
  --full                     Install everything (adds acf/guide/, pipelines/, scorers/, evals, multi-repo)
  --minimal                  Alias for default Core install (rules, core skills/templates/scripts)
  --dry-run                  Show what the installer would do. Change nothing.
  --yes, -y                  Non-interactive mode (accept defaults & replace acf/)
  -h, --help                 Show this help
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --ref) REF="${2:?--ref needs a value}"; shift 2 ;;
    --profile) PROFILE="${2:?--profile needs greenfield or brownfield}"; shift 2 ;;
    --dir) DIR="${2:?--dir needs a value}"; shift 2 ;;
    --full) FULL=1; shift ;;
    --minimal) FULL=0; shift ;;
    --dry-run) DRY_RUN=1; shift ;;
    --yes|-y) YES=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
done

say()  { printf '%s\n' "$*"; }
step() { printf '  %s\n' "$*"; }
fail() { printf 'Error: %s\n' "$*" >&2; exit 1; }

can_prompt() {
  [ "$DRY_RUN" -eq 0 ] && [ "$YES" -eq 0 ] && (exec </dev/tty) 2>/dev/null
}

ask() {
  prompt="$1"
  default="$2"
  if can_prompt; then
    printf '  %s [%s]: ' "$prompt" "$default" >/dev/tty
    read -r ans </dev/tty 2>/dev/null || ans=""
    if [ -n "$ans" ]; then printf '%s' "$ans"; else printf '%s' "$default"; fi
  else
    printf '%s' "$default"
  fi
}

command -v tar >/dev/null 2>&1 || fail "tar is required."
if command -v curl >/dev/null 2>&1; then
  fetch() { curl -fsSL "$1" -o "$2"; }
elif command -v wget >/dev/null 2>&1; then
  fetch() { wget -q "$1" -O "$2"; }
else
  fail "curl or wget is required."
fi

[ -d "$DIR" ] || fail "Directory not found: $DIR"
DIR=$(cd "$DIR" && pwd)

# Auto-detect greenfield vs brownfield when --profile is not specified.
if [ -z "$PROFILE" ]; then
  if [ -d "$DIR/src" ] || [ -f "$DIR/package.json" ] || [ -f "$DIR/go.mod" ] || [ -f "$DIR/Cargo.toml" ] || [ -f "$DIR/pyproject.toml" ] || [ -f "$DIR/pom.xml" ]; then
    DETECTED_PROFILE="brownfield"
  else
    DETECTED_PROFILE="greenfield"
  fi
  PROFILE=$(ask "Project profile (greenfield/brownfield)" "$DETECTED_PROFILE")
fi

case "$PROFILE" in
  greenfield|brownfield) ;;
  *) fail "Invalid --profile: $PROFILE (expected greenfield or brownfield)" ;;
esac

# Download the requested version into a temporary directory.
TMP=$(mktemp -d 2>/dev/null || mktemp -d -t acf)
trap 'rm -rf "$TMP"' EXIT INT TERM

case "$REF" in
  v[0-9]*)
    URL="https://codeload.github.com/$REPO/tar.gz/refs/tags/$REF"
    FALLBACK_URL="https://codeload.github.com/$REPO/tar.gz/refs/heads/$REF"
    ;;
  *)
    URL="https://codeload.github.com/$REPO/tar.gz/refs/heads/$REF"
    FALLBACK_URL=""
    ;;
esac

say "ACF installer"
say "  Version: $REF"
say "  Profile: $PROFILE"
if [ "$FULL" -eq 1 ]; then say "  Package: full"; else say "  Package: core (pass --full for guide, CI pipelines, scorers, evals)"; fi
say "  Project: $DIR"
[ "$DRY_RUN" -eq 1 ] && say "  Mode:    dry run (no changes)"
say ""

if ! fetch "$URL" "$TMP/acf.tar.gz" 2>/dev/null; then
  if [ -n "$FALLBACK_URL" ] && fetch "$FALLBACK_URL" "$TMP/acf.tar.gz" 2>/dev/null; then
    step "Tag $REF not found; using branch $REF."
  else
    fail "Download failed: $URL"
  fi
fi
tar -xzf "$TMP/acf.tar.gz" -C "$TMP" || fail "Could not unpack the archive."
SRC=$(find "$TMP" -mindepth 1 -maxdepth 1 -type d | head -n 1)
[ -n "$SRC" ] && [ -d "$SRC/acf" ] || fail "The archive does not contain acf/. Check --ref."

NEW_VERSION=$(cat "$SRC/acf/VERSION" 2>/dev/null || echo "unknown")

run() { if [ "$DRY_RUN" -eq 1 ]; then step "[dry run] $*"; else "$@"; fi; }

prune_to_core() {
  [ "$FULL" -eq 1 ] && return 0
  run rm -rf "$DIR/acf/guide" "$DIR/acf/pipelines" "$DIR/acf/scorers"
  run rm -f \
    "$DIR/acf/scripts/eval-model.sh" \
    "$DIR/acf/skills/model-eval.md" \
    "$DIR/acf/skills/parallel-work.md" \
    "$DIR/acf/skills/architecture-refinement.md" \
    "$DIR/acf/templates/eval-case.md" \
    "$DIR/acf/templates/model-transition.md" \
    "$DIR/acf/templates/repos.md"
}

# 1. Framework files: install or replace acf/.
if [ -d "$DIR/acf" ]; then
  OLD_VERSION=$(cat "$DIR/acf/VERSION" 2>/dev/null || echo "unknown")
  say "acf/ exists (version $OLD_VERSION). It will be replaced with version $NEW_VERSION."
  if [ -f "$DIR/acf/NOTICE.md" ]; then
    step "Your acf/NOTICE.md is kept, because it records your changes."
  fi
  if [ "$DRY_RUN" -eq 0 ] && [ "$YES" -eq 0 ]; then
    if (exec </dev/tty) 2>/dev/null; then
      printf '  Replace acf/? [y/N] '
      read -r ANSWER </dev/tty 2>/dev/null || ANSWER=""
      case "$ANSWER" in y|Y|yes|YES) ;; *) say "Stopped. Nothing changed."; exit 0 ;; esac
    else
      fail "acf/ exists. Run again with --yes to replace it."
    fi
  fi
  if [ -f "$DIR/acf/NOTICE.md" ]; then run cp "$DIR/acf/NOTICE.md" "$TMP/NOTICE.keep"; fi
  run rm -rf "$DIR/acf"
  run cp -R "$SRC/acf" "$DIR/acf"
  prune_to_core
  if [ -f "$TMP/NOTICE.keep" ]; then run cp "$TMP/NOTICE.keep" "$DIR/acf/NOTICE.md"; fi
  step "Replaced acf/ ($OLD_VERSION -> $NEW_VERSION)."
else
  run cp -R "$SRC/acf" "$DIR/acf"
  prune_to_core
  step "Installed acf/ (version $NEW_VERSION)."
fi

# 2. Project-owned files: create only what is missing. Never overwrite.
CREATED=0
CHARTER_NEW=0
[ -e "$DIR/acf-project/ACF_CHARTER.md" ] || CHARTER_NEW=1

for item in $(cd "$SRC/acf-project" && find . -mindepth 1 | sort); do
  rel="${item#./}"
  # Greenfield profile skips evaluation-set and retrospectives until needed.
  if [ "$PROFILE" = "greenfield" ]; then
    case "$rel" in
      evaluation-set|evaluation-set/*|retrospectives|retrospectives/*) continue ;;
    esac
  fi
  target="$DIR/acf-project/$rel"
  if [ -d "$SRC/acf-project/$item" ]; then
    [ -d "$target" ] || { run mkdir -p "$target"; CREATED=1; }
  elif [ ! -e "$target" ]; then
    run mkdir -p "$(dirname "$target")"
    run cp "$SRC/acf-project/$item" "$target"
    CREATED=1
  fi
done
if [ "$CREATED" -eq 1 ]; then
  step "Created missing parts of acf-project/ ($PROFILE profile). Existing files untouched."
else
  step "acf-project/ is complete. Nothing changed."
fi

# 2b. Interactive charter fill when ACF_CHARTER.md was just created.
if [ "$CHARTER_NEW" -eq 1 ] && [ "$DRY_RUN" -eq 0 ] && [ -f "$DIR/acf-project/ACF_CHARTER.md" ]; then
  say ""
  say "Configuring acf-project/ACF_CHARTER.md (press Enter to keep defaults):"
  DEFAULT_NAME=$(basename "$DIR")
  PROJ_NAME=$(ask "Project name" "$DEFAULT_NAME")
  REPO_MODE=$(ask "Repository mode (single-repo/multi-repo)" "single-repo")
  BUILD_MODEL=$(ask "Build model name" "[name]")
  BUILD_VER=$(ask "Build model pinned version" "[version]")
  REVIEW_MODEL=$(ask "Blind-review model name (different family)" "[name]")
  REVIEW_VER=$(ask "Blind-review model pinned version" "[version]")
  DEFAULT_BUDGET=$(ask "Default ticket budget (USD)" "3.00")

  awk \
    -v pname="$PROJ_NAME" \
    -v prof="$PROFILE" \
    -v rmode="$REPO_MODE" \
    -v bmod="$BUILD_MODEL" \
    -v bver="$BUILD_VER" \
    -v rmod="$REVIEW_MODEL" \
    -v rver="$REVIEW_VER" \
    -v budg="$DEFAULT_BUDGET" '
    {
      gsub(/\[project-name\]/, pname)
      gsub(/greenfield \| brownfield/, prof)
      gsub(/single-repo \| multi-repo/, rmode)
      if ($0 ~ /^\| Build \|/) { print "| Build | " bmod " | " bver " |"; next }
      if ($0 ~ /^\| Blind review \|/) { print "| Blind review | " rmod " | " rver " |"; next }
      if ($0 ~ /^\| Build \/ Frontend \|/) { print "| Build / Frontend | 150000 | " budg " | 75% / 100% |"; next }
      print
    }
  ' "$DIR/acf-project/ACF_CHARTER.md" > "$TMP/charter.md"
  mv "$TMP/charter.md" "$DIR/acf-project/ACF_CHARTER.md"
  step "Filled acf-project/ACF_CHARTER.md."
fi

# 3. Root AGENTS.md: create only if missing.
if [ -e "$DIR/AGENTS.md" ]; then
  run cp "$SRC/AGENTS.md" "$DIR/AGENTS.acf-example.md"
  step "AGENTS.md exists and was not changed."
  step "Compare it with AGENTS.acf-example.md, merge new rules, then delete the example."
else
  run cp "$SRC/AGENTS.md" "$DIR/AGENTS.md"
  step "Created AGENTS.md."
fi

# 4. Auto-wire existing agent tool files so ACF works immediately.
wire_pointer() {
  tool_file="$1"
  if [ -f "$tool_file" ]; then
    if ! grep -q 'AGENTS.md' "$tool_file" 2>/dev/null; then
      if [ "$DRY_RUN" -eq 1 ]; then
        step "[dry run] append AGENTS.md pointer to $tool_file"
      else
        printf '\n<!-- ACF pointer -->\nRead and obey `AGENTS.md` (and `acf/AGENTS.md`) before any other action.\n' >> "$tool_file"
        step "Wired $tool_file -> AGENTS.md."
      fi
    fi
  fi
}
wire_pointer "$DIR/CLAUDE.md"
wire_pointer "$DIR/GEMINI.md"
wire_pointer "$DIR/.github/copilot-instructions.md"
wire_pointer "$DIR/.windsurfrules"
wire_pointer "$DIR/.cursorrules"

if [ -d "$DIR/.cursor" ] && [ ! -f "$DIR/.cursor/rules/acf.mdc" ]; then
  if [ "$DRY_RUN" -eq 1 ]; then
    step "[dry run] create $DIR/.cursor/rules/acf.mdc"
  else
    mkdir -p "$DIR/.cursor/rules"
    printf '%s\n' '---' 'description: Agentic Coding Framework (ACF) rules' 'alwaysApply: true' '---' '' 'Read and obey `AGENTS.md` (and `acf/AGENTS.md`) before any other action.' > "$DIR/.cursor/rules/acf.mdc"
    step "Created .cursor/rules/acf.mdc -> AGENTS.md."
  fi
fi

# 5. Detect v0.1.0 layout and suggest migration.
V1_DETECTED=0
if [ -d "$DIR/acf-project/ubiquitous-language" ] || [ -d "$DIR/acf-project/adr" ] || [ -d "$DIR/acf-project/architecture" ]; then
  V1_DETECTED=1
fi

say ""
say "Done. Next steps:"
if [ "$V1_DETECTED" -eq 1 ]; then
  say "  * v0.1.0 layout detected! Run: sh acf/scripts/migrate-v0.2.sh --dry-run"
  say "    See acf/MIGRATING.md for full upgrade steps."
fi
say "  1. Open acf/START_HERE.md"
if [ "$PROFILE" = "brownfield" ]; then
  say "  2. Ask your agent: \"Run acf/skills/bootstrap.md on <active module>.\""
else
  say "  2. Ask your agent: \"Run acf/skills/probe.md on <first domain term>.\""
fi
if [ "$FULL" -eq 1 ]; then
  say "  3. Optional CI pipelines: cp acf/pipelines/github-actions/acf-*.yml .github/workflows/"
else
  say "  3. Local pipeline (no CI needed): sh acf/scripts/local-pipeline.sh --install-hook"
  say "     (Re-run with --full to also install acf/guide/, CI pipelines, webhooks, scorers, and evals.)"
fi
say "  4. Protect permission-gated paths with CODEOWNERS:"
say "     https://github.com/$REPO/blob/main/examples/ci/CODEOWNERS"
say ""
say "ACF by Gabriel Slawski, licensed under CC BY 4.0. Keep acf/NOTICE.md."
