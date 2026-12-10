#!/usr/bin/env bash
# Publish: check, rebuild HTML, show a brief status, ask for confirmation,
# then commit and push to GitHub.
#
# Usage: scripts/publish.sh ["commit message"]
#   Non-interactive: set FORCE=1 to skip the confirmation prompt.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

COMMIT_MSG="${1:-}"
BRANCH="$(git rev-parse --abbrev-ref HEAD)"

# --- 1. Run checks ---
echo "==> Running chapter checks ..."
CHECK_OUTPUT=$(bash scripts/check.sh 2>&1) || true
echo "$CHECK_OUTPUT"

CHECK_LINE=$(printf '%s\n' "$CHECK_OUTPUT" | grep '^Summary:' || echo "Summary: ? errors, ? warnings")
CHECK_ERRORS=$(printf '%s' "$CHECK_LINE" | awk '{print $2}')
CHECK_WARNINGS=$(printf '%s' "$CHECK_LINE" | awk '{print $4}')

# --- 2. Build HTML ---
echo ""
echo "==> Rebuilding HTML ..."
BUILD_OUTPUT=$(bash scripts/build-html.sh 2>&1)
echo "$BUILD_OUTPUT"

# --- 3. Show status ---
echo ""
echo "=============================================="
echo " STATUS SUMMARY"
echo "=============================================="
printf "  Checks:  %s errors, %s warnings\n" "$CHECK_ERRORS" "$CHECK_WARNINGS"
printf "  HTML:    build/index.html synced to docs/index.html\n"
printf "  Branch:  %s -> origin/%s\n" "$BRANCH" "$BRANCH"

if [ "$CHECK_ERRORS" != "0" ]; then
  echo ""
  echo "  !! There are check errors. Fix them before publishing."
  exit 1
fi

# --- 4. What would be committed ---
git add -A
if git diff --cached --quiet; then
  echo ""
  echo "  No changes to commit or push."
  exit 0
fi

echo ""
echo "  Changes to commit:"
git diff --cached --stat | sed 's/^/    /'
echo ""
printf "  Unpushed commits on %s: %s\n" "$BRANCH" "$(git rev-list --count "origin/$BRANCH..$BRANCH" 2>/dev/null || echo '?')"

# --- 5. Confirm and push ---
echo ""
if [ -n "${FORCE:-}" ]; then
  REPLY="y"
  echo "Commit and push to GitHub? [y/N] y (FORCE set)"
else
  printf "Commit and push to GitHub? [y/N] "
  read -r REPLY
fi

case "$REPLY" in
  [Yy]*)
    if [ -z "$COMMIT_MSG" ]; then
      COMMIT_MSG="Publish: checks pass, HTML rebuilt ($(date +%Y-%m-%d))"
    fi
    git commit -m "$COMMIT_MSG"
    git push origin "$BRANCH"
    echo ""
    echo "==> Pushed successfully."
    ;;
  *)
    git reset --quiet
    echo "Aborted. Nothing was committed or pushed."
    ;;
esac
