#!/usr/bin/env bash
# Új fejezet vázlatának létrehozása a sablonból.
#
# Használat:
#   bash scripts/uj-fejezet.sh 4 "Jelszavak, amelyek nem felejtődnek el" "serdulo-15-18,szulo" II
#
# Argumentumok:
#   1. fejezetszám (a fájlnév is ebből jön)
#   2. címszöveg ékezetesen, idézőjel nélkül
#   3. olvasócsoportok, vesszővel ( lásd spec.md 3. pont)
#   4. rész római számmal, opcionális
#   5. fájlnév-átírás, ha a címából nem lesz jó slug
#
# A fájl nem létezik még, különben a szkilla megáll.

set -euo pipefail

GYOKER="$(cd "$(dirname "$0")/.." && pwd)"
SZAM="${1:?Fejezetszám kell, például: 4}"
CIM="${2:?Cím kell, idézőjel nélkül}"
OLVASOK="${3:-szulo}"
RESZ="${4:-}"
SLUG="${5:-}"

if [ -z "$SLUG" ]; then
  # Ékezet átirása: a macOS iconv TRANSLIT nyers, ezért kézzel cseréljük le.
  SLUG="$(printf '%s' "$CIM" \
    | tr '[:upper:]' '[:lower:]' \
    | sed -e 's/á/a/g; s/é/e/g; s/í/i/g; s/ó/o/g; s/ö/o/g; s/ő/o/g; s/ú/u/g; s/ű/u/g' \
    -e 's/[^a-z0-9]/-/g' -e 's/-\{2,\}/-/g' -e 's/^-//' -e 's/-$//')"
fi

mkdir -p "$GYOKER/tartalom"
NEV="$(printf '%02d' "$SZAM")-$SLUG.md"
CEL="$GYOKER/tartalom/$NEV"

if [ -e "$CEL" ]; then
  echo "Már létezik: $CEL" >&2
  exit 1
fi

sed -e "s|__SZAM__|$SZAM|g" \
    -e "s|__CIM__|$CIM|g" \
    -e "s|__OLVASOK__|$OLVASOK|g" \
    -e "s|__RESZ__|$RESZ|g" \
    -e "s|__MA__|$(date +%Y-%m-%d)|g" \
    "$GYOKER/sablonok/fejezet.md" > "$CEL"

echo " Elkészült: tartalom/$NEV"
echo " A teendők: töltsd ki a [TODO] jelölteket, majd futtasd: make ellenoriz"
