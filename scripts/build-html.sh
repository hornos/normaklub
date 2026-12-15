#!/usr/bin/env bash
# Rebuild the self-contained HTML output and sync it to docs/ for GitHub Pages.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

make html

# One-page PDF handout needs lualatex + rsvg-convert (see Makefile: onepager).
# GitHub Pages runners only have pandoc; there the committed docs/ PDF is kept.
if command -v lualatex >/dev/null 2>&1 && command -v rsvg-convert >/dev/null 2>&1; then
  make onepager
elif [ ! -s "$ROOT/docs/csaladi-digitalis-terv.pdf" ]; then
  echo "WARNING: lualatex/rsvg-convert missing and no committed one-pager PDF found." >&2
fi

mkdir -p docs
cp "$ROOT/build/index.html" "$ROOT/docs/index.html"
touch "$ROOT/docs/.nojekyll"

# Keep a build-side copy so the PDF link works when opening build/index.html too.
if [ -s "$ROOT/docs/csaladi-digitalis-terv.pdf" ]; then
  cp "$ROOT/docs/csaladi-digitalis-terv.pdf" "$ROOT/build/csaladi-digitalis-terv.pdf"
fi

printf '\nHTML ready: %s\n' "$ROOT/build/index.html"
printf 'One-pager PDF: %s\n' "$ROOT/docs/csaladi-digitalis-terv.pdf"
printf 'GitHub Pages copy: %s\n' "$ROOT/docs/index.html"
