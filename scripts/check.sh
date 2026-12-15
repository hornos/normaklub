#!/usr/bin/env bash
# Manuscript checks: tooling, front matter, links, spelling.
#
#   bash scripts/check.sh                        # every chapter
#   bash scripts/check.sh chapters/04-jelszavak.md   # one chapter
#
# Exit code 1 means the build would break: a required front matter key is missing,
# a local link is dead, or the status value is unknown. Warnings are advisory only:
# open [TODO] items, unknown words, a stale last-review date.
#
# Two intentional quirks:
#   - Write plain quotation marks in the text; pandoc turns them into the Hungarian
#     „…” pair because of the `smart` extension and `lang: hu`.
#   - YAML keys and status values stay ASCII (no accents) so scripts can read them.
#     Prose is Hungarian, the harness is English.

set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT" || exit 1

ERRORS=0
WARNINGS=0
STATUSES="plan draft copy review done"
REQUIRED="chapter-title summary chapter audience status last-review"
TMP="$(mktemp)"
trap 'rm -f "$TMP" "$TMP.text"' EXIT

tools() {
  printf 'Tools\n'
  if command -v pandoc >/dev/null; then
    printf '  pandoc %s\n' "$(pandoc --version | head -1 | cut -d' ' -f2)"
  else
    printf '  ERROR: pandoc is missing (brew install pandoc)\n'; ERRORS=$((ERRORS+1))
  fi
  command -v lualatex >/dev/null \
    || printf '  warning: no lualatex, the PDF target will fail\n'
  command -v rsvg-convert >/dev/null \
    || printf '  warning: no rsvg-convert, the SVG figures cannot be converted\n'
  if command -v hunspell >/dev/null; then
    # `grep -q` exits early and SIGPIPE would fail the pipeline under pipefail
    if ! hunspell -D 2>&1 | grep 'hu_HU' >/dev/null; then
      printf '  warning: no hu_HU hunspell dictionary\n'
    fi
  else
    printf '  warning: no hunspell, the spell check is skipped\n'
  fi
  printf '\n'
}

frontmatter() {
  local file="$1" key status todo words review days
  head -n 1 "$file" | grep -q '^---$' \
    || { printf '  ERROR: no YAML front matter\n'; ERRORS=$((ERRORS+1)); return; }
  for key in $REQUIRED; do
    grep -q "^$key:" "$file" \
      || { printf '  ERROR: missing key: %s\n' "$key"; ERRORS=$((ERRORS+1)); }
  done
  status="$(sed -n 's/^status:[[:space:]]*\([a-z]*\).*/\1/p' "$file" | head -1)"
  if [ -n "$status" ] && ! printf '%s\n' $STATUSES | grep -qx "$status"; then
    printf '  ERROR: unknown status: %s (allowed: %s)\n' "$status" "$STATUSES"
    ERRORS=$((ERRORS+1))
  fi
  todo="$(grep -c '\[TODO\]' "$file" || true)"
  words="$(wc -w < "$file" | tr -d ' ')"
  printf '  status: %s — %s words, %s open [TODO]\n' "${status:-?}" "$words" "$todo"
  [ "$todo" -gt 0 ] && WARNINGS=$((WARNINGS+1))
  review="$(sed -n 's/^last-review:[[:space:]]*\([0-9][0-9-]*\).*/\1/p' "$file" | head -1)"
  if [ -n "$review" ]; then
    days="$(( ( $(date +%s) \
      - $(date -j -f '%Y-%m-%d' "$review" +%s 2>/dev/null || date -d "$review" +%s 2>/dev/null || echo 0) ) \
      / 86400 ))"
    if [ "$days" -gt 365 ]; then
      printf '  warning: last-review is %d days old\n' "$days"
      WARNINGS=$((WARNINGS+1))
    fi
  fi
}

links() {
  local file="$1" target before
  before="$ERRORS"
  grep -oE '\]\([^)]+\)' "$file" | sed -e 's/^](//' -e 's/)$//' > "$TMP" || true
  while IFS= read -r target; do
    case "$target" in
      http://*|https://*|mailto:*|\#*|/*) continue ;;
    esac
    target="${target%%#*}"
    [ -z "$target" ] && continue
    if [ ! -e "$target" ] && [ ! -e "chapters/$target" ] && [ ! -e "docs/$target" ]; then
      printf '  ERROR: dead link: %s\n' "$target"
      ERRORS=$((ERRORS+1))
    fi
  done < "$TMP"
  return 0
}

spelling() {
  command -v hunspell >/dev/null && [ -f templates/hunspell-user.dic ] || return 0
  local file="$1" list
  # drop the front matter, inline code and URLs: they are not prose
  awk 'NR==1 && /^---$/ {skip=1; next} skip && /^---$/ {skip=0; next} !skip' "$file" \
    | sed -e 's/`[^`]*`//g' -e 's/\[[^]]*\]([^)]*)//g' -e 's/https\?:\/\/[^ )]*//g' > "$TMP.text"
  list="$(hunspell -l -d hu_HU -p templates/hunspell-user.dic "$TMP.text" 2>/dev/null \
    | grep -vE '^[A-Za-z0-9+._/-]+$' | grep -vE '[a-zá-ú]\.[a-z]{2,}$' | grep -vE '^[0-9]' \
    | sort -u | head -25 | tr '\n' ' ')"
  if [ -n "${list// /}" ]; then
    printf '  unknown word: %s\n' "$list"
    printf '    (verify it, or add the correct form to templates/hunspell-user.dic)\n'
    WARNINGS=$((WARNINGS+1))
  fi
  return 0
}

tools

if [ "$#" -gt 0 ]; then
  FILES="$*"
else
  FILES="$(find chapters -maxdepth 1 -name '*.md' 2>/dev/null | sort)"
fi

if [ -z "$FILES" ]; then
  printf 'ERROR: no chapters in chapters/\n'
  exit 1
fi

printf 'Chapters\n'
for file in $FILES; do
  printf '%s\n' "$file"
  frontmatter "$file"
  links "$file"
  spelling "$file"
done

printf '\nSummary: %d errors, %d warnings\n' "$ERRORS" "$WARNINGS"
[ "$ERRORS" -eq 0 ] || exit 1
