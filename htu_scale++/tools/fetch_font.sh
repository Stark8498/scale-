#!/usr/bin/env bash
# fetch_font.sh — re-acquire the pinned Nunito Bold TTF.
#
# You should not normally need this: tools/fonts/Nunito-Bold.ttf is committed, so a
# fresh clone or a copied folder already has it. Use this only if the file is
# missing or its checksum no longer matches.
#
# Getting a static Nunito Bold is genuinely awkward. All three obvious routes fail:
#
#   1. github.com/google/fonts/ofl/nunito/static/Nunito-Bold.ttf  -> 404.
#      Nunito is distributed as a variable font now.
#   2. Nunito[wght].ttf, the variable file, parses in opentype.js as its DEFAULT
#      instance and reports itself "Nunito ExtraLight" (usWeightClass 200). Far too
#      light to read as a dimension label. opentype.js 1.3.4 cannot instance a
#      variable font at wght=700.
#   3. Asking fonts.googleapis.com with an old-IE user agent yields an EOT file,
#      which opentype.js rejects outright.
#
# What works: an Android 4 user agent makes Google serve plain TrueType.
#
# Usage:  bash tools/fetch_font.sh

set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/fonts"
TTF="$DIR/Nunito-Bold.ttf"
OFL="$DIR/OFL.txt"
EXPECTED_SHA="c4ee3c72ba7b147e5386f71fe18f7c076016c947b8956a7affcd338101f9ddcd"

UA="Mozilla/5.0 (Linux; U; Android 4.0.3; en-us) AppleWebKit/534.30 (KHTML, like Gecko) Version/4.0 Mobile Safari/534.30"

mkdir -p "$DIR"

echo "Resolving the static Bold instance..."
CSS=$(curl -fsSL --max-time 60 -A "$UA" \
  "https://fonts.googleapis.com/css2?family=Nunito:wght@700")
URL=$(printf '%s' "$CSS" | grep -o 'https://[^)]*' | head -1)

if [ -z "${URL:-}" ]; then
  echo "Could not resolve a font URL from the Google Fonts CSS response." >&2
  exit 1
fi
echo "  $URL"

curl -fsSL --max-time 120 -A "$UA" -o "$TTF.tmp" "$URL"

# Reject anything that is not TrueType before it can reach the build.
MAGIC=$(head -c 4 "$TTF.tmp" | od -An -tx1 | tr -d ' \n')
case "$MAGIC" in
  00010000|74727565) ;;                       # TrueType
  4f54544f) echo "Got OpenType/CFF, expected TrueType." >&2; rm -f "$TTF.tmp"; exit 1 ;;
  *) echo "Got an unrecognised format (magic $MAGIC) — likely EOT or WOFF." >&2
     rm -f "$TTF.tmp"; exit 1 ;;
esac

mv "$TTF.tmp" "$TTF"

if [ ! -f "$OFL" ]; then
  echo "Fetching OFL.txt..."
  curl -fsSL --max-time 60 -o "$OFL" \
    "https://raw.githubusercontent.com/google/fonts/main/ofl/nunito/OFL.txt"
fi

ACTUAL_SHA=$(sha256sum "$TTF" | cut -d' ' -f1)
echo
echo "  file   : $TTF"
echo "  bytes  : $(wc -c < "$TTF")"
echo "  sha256 : $ACTUAL_SHA"

if [ "$ACTUAL_SHA" = "$EXPECTED_SHA" ]; then
  echo "  MATCHES the pinned checksum. Safe to run \`rake glyphs\`."
else
  echo
  echo "  WARNING: does NOT match the pinned checksum" >&2
  echo "  expected $EXPECTED_SHA" >&2
  echo
  echo "  Google has re-cut the font. The glyph asset will differ, so"
  echo "  \`rake glyphs:verify\` will fail until the new checksum is recorded in"
  echo "  src/htu_scale++/assets/glyphs/nunito-bold.meta.json — and the rendered"
  echo "  output should be eyeballed before accepting it." >&2
  exit 2
fi
