#!/usr/bin/env bash
# Create a chapter skeleton from templates/chapter.md.
#
# Usage:
#   bash scripts/new-chapter.sh 4 "Jelszavak, amelyek nem felejtődnek el" "serdulo-15-18,szulo" II
#
# Arguments:
#   1. chapter number (also drives the file name)
#   2. title, with accents, without quotation marks
#   3. audience labels, comma separated (see spec.md section 3)
#   4. part, roman numeral, optional
#   5. file slug, optional — only if the title does not slug well
#
# The script stops if the file already exists. The generated skeleton is Hungarian:
# it is manuscript text, not harness text.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NUMBER="${1:?a chapter number is required, for example: 4}"
TITLE="${2:?a title is required}"
AUDIENCE="${3:-szulo}"
PART="${4:-}"
SLUG="${5:-}"

if [ -z "$SLUG" ]; then
  # transliterate by hand: iconv TRANSLIT on macOS mangles Hungarian accents
  SLUG="$(printf '%s' "$TITLE" \
    | tr '[:upper:]' '[:lower:]' \
    | sed -e 's/á/a/g; s/é/e/g; s/í/i/g; s/ó/o/g; s/ö/o/g; s/ő/o/g; s/ú/u/g; s/ű/u/g' \
    -e 's/[^a-z0-9]/-/g' -e 's/-\{2,\}/-/g' -e 's/^-//' -e 's/-$//')"
fi

mkdir -p "$ROOT/chapters"
NAME="$(printf '%02d' "$NUMBER")-$SLUG.md"
TARGET="$ROOT/chapters/$NAME"

if [ -e "$TARGET" ]; then
  echo "Already exists: chapters/$NAME" >&2
  exit 1
fi

sed -e "s|__NUMBER__|$NUMBER|g" \
    -e "s|__TITLE__|$TITLE|g" \
    -e "s|__AUDIENCE__|$AUDIENCE|g" \
    -e "s|__PART__|$PART|g" \
    -e "s|__TODAY__|$(date +%Y-%m-%d)|g" \
    "$ROOT/templates/chapter.md" > "$TARGET"

echo "Created: chapters/$NAME"
echo "Next: fill in the [TODO] items, then run: make check"
