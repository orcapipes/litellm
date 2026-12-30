#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
HOOKS_DIR="$ROOT/scripts/git-hooks"

if [[ ! -d "$HOOKS_DIR" ]]; then
  echo "hooks directory not found: $HOOKS_DIR" >&2
  exit 1
fi

chmod +x "$HOOKS_DIR"/pre-push

git -C "$ROOT" config core.hooksPath scripts/git-hooks

echo "Installed git hooks -> scripts/git-hooks"
echo "  pre-push: blocks direct pushes to main"
echo ""
echo "Bypass: SKIP_HOOKS=1 git push ..."
