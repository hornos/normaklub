#!/usr/bin/env bash
# Rebuild the self-contained HTML output and sync it to docs/ for GitHub Pages.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

make html

mkdir -p docs
cp "$ROOT/build/index.html" "$ROOT/docs/index.html"
touch "$ROOT/docs/.nojekyll"

printf '\nHTML ready: %s\n' "$ROOT/build/index.html"
printf 'GitHub Pages copy: %s\n' "$ROOT/docs/index.html"
