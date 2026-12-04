#!/usr/bin/env bash
# Kézirat-ellenőrzés: eszközök, frontmatter, hivatkozások, helyesírás.
#
#   bash scripts/ellenoriz.sh                          # minden fejezet
#   bash scripts/ellenoriz.sh tartalom/04-jelszavak.md  # egy fejezet
#
# Hiba (kilépési kód 1) akkor van, ha a build elromlana: hiányzó kötelező
# frontmatter-mezők, törött helyi hivatkozás, ismeretlen állapot.
# A figyelmeztetés csak lista: sok [TODO], sok ismeretlen szó, öreg dátum.
#
# A szövegben sima idézőjelet írj: a pandoc a `smart` kapcsolóval és a
# `lang: hu` alapján alakít belőle „magyar idézőjelet”. Az ékezet nélküli
# YAML-értékek (status, audience) szándékosak, mert szkriptek olvaszják.

set -uo pipefail

GYOKER="$(cd "$(dirname "$0")/.." && pwd)"
cd "$GYOKER" || exit 1

HIBA=0
FIGYELEM=0
ALLAPOTOK="terv vazlat peldany lektor kesz"
KOTELEZO="chapter-title summary chapter audience status last-review"
IDEIGLEN="$(mktemp)"
trap 'rm -f "$IDEIGLEN"' EXIT

eszkozok() {
  printf 'Eszközök\n'
  if command -v pandoc >/dev/null; then
    printf '  pandoc %s\n' "$(pandoc --version | head -1 | cut -d' ' -f2)"
  else
    printf '  HIBA: nincs pandoc (brew install pandoc)\n'; HIBA=$((HIBA+1))
  fi
  command -v lualatex >/dev/null \
    || printf '  figyelmeztetés: nincs lualatex, a PDF nem fordul\n'
  if command -v hunspell >/dev/null; then
    # A `grep -q` korán kilép, és a SIGPIPE a pipefail miatt hibának számítene.
    if ! hunspell -D 2>&1 | grep 'hu_HU' >/dev/null; then
      printf '  figyelmeztetés: nincs hu_HU hunspell szótár\n'
    fi
  else
    printf '  figyelmeztetés: nincs hunspell, a helyesírás ki marad\n'
  fi
  printf '\n'
}

frontmatter() {
  local fajl="$1" mez all todo darab utolso kul
  head -n 1 "$fajl" | grep -q '^---$' \
    || { printf '  HIBA: nincs YAML frontmatter\n'; HIBA=$((HIBA+1)); return; }
  for mez in $KOTELEZO; do
    grep -q "^$mez:" "$fajl" \
      || { printf '  HIBA: hiányzó mező: %s\n' "$mez"; HIBA=$((HIBA+1)); }
  done
  all="$(sed -n 's/^status:[[:space:]]*\([a-z]*\).*/\1/p' "$fajl" | head -1)"
  if [ -n "$all" ] && ! printf '%s\n' $ALLAPOTOK | grep -qx "$all"; then
    printf '  HIBA: ismeretlen állapot: %s (megengedett: %s)\n' "$all" "$ALLAPOTOK"
    HIBA=$((HIBA+1))
  fi
  todo="$(grep -c '\[TODO\]' "$fajl" || true)"
  darab="$(wc -w < "$fajl" | tr -d ' ')"
  printf '  állapot: %s — %s szó, %s kitöltetlen [TODO]\n' "${all:-?}" "$darab" "$todo"
  [ "$todo" -gt 0 ] && FIGYELEM=$((FIGYELEM+1))
  utolso="$(sed -n 's/^last-review:[[:space:]]*\([0-9][0-9-]*\).*/\1/p' "$fajl" | head -1)"
  if [ -n "$utolso" ]; then
    kul="$(( ( $(date +%s) \
      - $(date -j -f '%Y-%m-%d' "$utolso" +%s 2>/dev/null || date -d "$utolso" +%s 2>/dev/null || echo 0) ) \
      / 86400 ))"
    if [ "$kul" -gt 365 ]; then
      printf '  figyelmeztetés: a last-review %d napos\n' "$kul"
      FIGYELEM=$((FIGYELEM+1))
    fi
  fi
}

hivatkozasok() {
  local fajl="$1" kul elotti=
  elotti="$HIBA"
  grep -oE '\]\([^)]+\)' "$fajl" | sed -e 's/^](//' -e 's/)$//' > "$IDEIGLEN" || true
  while IFS= read -r kul; do
    case "$kul" in
      http://*|https://*|mailto:*|\#*|/*) continue ;;
    esac
    kul="${kul%%#*}"
    [ -z "$kul" ] && continue
    if [ ! -e "$kul" ] && [ ! -e "tartalom/$kul" ]; then
      printf '  HIBA: törött hivatkozás: %s\n' "$kul"
      HIBA=$((HIBA+1))
    fi
  done < "$IDEIGLEN"
  return 0
}

helyesiras() {
  command -v hunspell >/dev/null && [ -f sablonok/sajat-szotar.dic ] || return 0
  local fajl="$1" lista
  # A frontmatter-t kivesszük: a kulcsok és az ASCII állapotjelek nem szöveg.
  awk 'NR==1 && /^---$/ {fejezet=1; next} fejezet && /^---$/ {fejezet=0; next} !fejezet' "$fajl" \
    | sed -e 's/`[^`]*`//g' -e 's/\[[^]]*\]([^)]*)//g' -e 's/https\?:\/\/[^ )]*//g' > "$IDEIGLEN.text"
  lista="$(hunspell -l -d hu_HU -p sablonok/sajat-szotar.dic "$IDEIGLEN.text" 2>/dev/null \
    | grep -vE '^[A-Za-z0-9+._/-]+$' | grep -vE '[a-zá-ú]\.[a-z]{2,}$' | grep -vE '^[0-9]' \
    | sort -u | head -25 | tr '\n' ' ')"
  rm -f "$IDEIGLEN.text"
  if [ -n "${lista// /}" ]; then
    printf '  ismeretlen szó: %s\n' "$lista"
    printf '    (ellenőrizd, vagy írd fel a sablonok/sajat-szotar.dic fájlra)\n'
    FIGYELEM=$((FIGYELEM+1))
  fi
  return 0
}

eszkozok

if [ "$#" -gt 0 ]; then
  FAJLOK="$*"
else
  FAJLOK="$(find tartalom -maxdepth 1 -name '*.md' 2>/dev/null | sort)"
fi

if [ -z "$FAJLOK" ]; then
  printf 'HIBA: nincs fejezet a tartalom/ mappában\n'
  exit 1
fi

printf 'Fejezetek\n'
for fajl in $FAJLOK; do
  printf '%s\n' "$fajl"
  frontmatter "$fajl"
  hivatkozasok "$fajl"
  helyesiras "$fajl"
done

printf '\nÖsszegzés: %d hiba, %d figyelmeztetés\n' "$HIBA" "$FIGYELEM"
[ "$HIBA" -eq 0 ] || exit 1
