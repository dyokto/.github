#!/bin/bash
# Renders the profile banner (assets/banner-{light,dark}.png) from the mascot faces.
# usage: assets/src/banner.sh <light|dark> <out.png>
# Fonts come from a dyokto.github.io checkout next to this repo; override with SITE=<path>. Needs ImageMagick 7.
set -euo pipefail
usage() { echo "usage: banner.sh <light|dark> <out.png>" >&2; exit 2; }
[ $# -eq 2 ] || usage
MODE=$1; OUT=$2
case "$MODE" in light|dark) ;; *) usage ;; esac
R=$(cd "$(dirname "$0")/../.." && pwd)
SITE=${SITE:-$R/../dyokto.github.io}
SANS=$SITE/fonts/schibsted-grotesk.woff2
MONO=$SITE/fonts/plex-mono-400.woff2
for f in "$SANS" "$MONO"; do [ -f "$f" ] || { echo "banner.sh: missing font $f (set SITE to a dyokto.github.io checkout)" >&2; exit 1; }; done
T=$(mktemp -d "${TMPDIR:-/tmp}/banner.XXXX")
trap 'rm -rf "$T"' EXIT
if [ "$MODE" = light ]; then BG='#F4F1EA'; INK='#121214'; SOFT='#6B665C'; RULE='#DDD7CB'
else BG='#121214'; INK='#ECE7DF'; SOFT='#8C877D'; RULE='#2A2A2D'; fi
W=1600; H=650; LEFT=147; GAP=223; FACE=190; FLOOR=520; TOP=280
names=(says-who who-are-you denied expired forged allowed)
# the first face is the officer himself; the rest are what he says at the door
labels=("officer" "401" "403" "expired" "forged" "fine.")
for j in 0 1 2 3 4 5; do
  f="$R/assets/mascot/${names[j]}.png"
  # outside of the head transparent, then trim to the ink
  magick "$f" -alpha set -fuzz 6% -fill none \
    -draw "color 0,0 floodfill" -draw "color 255,0 floodfill" \
    -draw "color 0,255 floodfill" -draw "color 255,255 floodfill" -trim +repage "$T/cut.png"
  if [ "$MODE" = dark ]; then
    # stamp mask: the orange square with its white 28, nothing around it
    magick "$T/cut.png" -alpha off -fuzz 22% -fill '#00FF00' -opaque '#FF5B14' \
      -fuzz 0 -fill black +opaque '#00FF00' -fill white -opaque '#00FF00' \
      -morphology Close Square:9 "$T/m.png"
    # paper -> BG, ink -> INK; level first so the paper lands exactly on BG
    magick "$T/cut.png" -alpha off -colorspace gray -negate -level 6%,100% \
      \( -size 1x2 gradient:"$BG"-"$INK" \) -clut "$T/rc.png"
    magick "$T/rc.png" \( "$T/cut.png" -alpha off \) "$T/m.png" -composite \
      \( "$T/cut.png" -alpha extract \) -compose CopyOpacity -composite "$T/f.png"
  else cp "$T/cut.png" "$T/f.png"; fi
  magick "$T/f.png" -resize x${FACE} "$T/$j.png"
  magick -size ${GAP}x60 xc:none -font "$MONO" -pointsize 36 -fill "$INK" \
    -gravity center -annotate +0+0 "${labels[j]}" "$T/l$j.png"
done
cmd=(magick -size ${W}x${H} xc:"$BG" -stroke "$RULE" -strokewidth 2)
for y in $(seq $TOP 40 $FLOOR); do cmd+=(-draw "line 0,$y $W,$y"); done
cmd+=(-stroke none -fill "$SOFT" -font "$MONO" -pointsize 20)
n=1; for y in $(seq $FLOOR -40 $TOP); do
  cmd+=(-annotate +40+$((y-10)) "$n" -annotate +$((W-60))+$((y-10)) "$n"); n=$((n+1)); done
# six slots of GAP px, centred on the canvas; each face stands on the floor
SLOT0=$(( (W - 6*GAP) / 2 ))
for j in 0 1 2 3 4 5; do
  fw=$(magick identify -format %w "$T/$j.png")
  x=$(( SLOT0 + j*GAP + (GAP - fw) / 2 ))
  cmd+=("$T/$j.png" -geometry +$x+$((FLOOR - FACE - 1)) -composite)
  cmd+=("$T/l$j.png" -geometry +$((SLOT0 + j*GAP))+$((FLOOR + 18)) -composite)
done
cmd+=(-fill "$INK" -font "$SANS" -pointsize 104 -annotate +$((SLOT0 + (GAP - FACE)/2 - 6))+158 "Says who?")
cmd+=(-depth 8 -define png:exclude-chunks=date,time "$OUT")
"${cmd[@]}"
