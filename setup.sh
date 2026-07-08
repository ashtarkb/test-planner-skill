#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
SKILLS_DIR="$PROJECT_ROOT/.cursor/skills"

echo "Installing into: $PROJECT_ROOT"

# 1. Install test-planner skill
mkdir -p "$SKILLS_DIR/test-planner/reference-tests-plans"
cp "$SCRIPT_DIR/SKILL.md" "$SKILLS_DIR/test-planner/SKILL.md"
echo "test-planner skill installed."

# 2. Install grill-me skill
if [ -d "$SKILLS_DIR/grill-me" ]; then
  echo "grill-me skill already installed — skipping."
else
  echo "Installing grill-me skill..."
  tmpdir=$(mktemp -d)
  git clone --depth 1 --filter=blob:none --sparse \
    https://github.com/mattpocock/skills.git "$tmpdir"
  cd "$tmpdir"
  git sparse-checkout set skills/productivity/grilling
  cd - > /dev/null
  mkdir -p "$SKILLS_DIR/grill-me"
  cp "$tmpdir/skills/productivity/grilling/SKILL.md" "$SKILLS_DIR/grill-me/SKILL.md"
  rm -rf "$tmpdir"
  echo "grill-me skill installed."
fi

echo ""
echo "Done. Add a reference test plan to:"
echo "  $SKILLS_DIR/test-planner/reference-tests-plans/"
