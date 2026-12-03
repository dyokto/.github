#!/bin/bash
# Renders the profile banner (assets/banner-{light,dark}.png) from the mascot faces.
# usage: assets/src/banner.sh <light|dark> <out.png>
# Fonts come from a dyokto.github.io checkout next to this repo; override with SITE=<path>. Needs ImageMagick 7.
set -euo pipefail
R=$(cd "$(dirname "$0")/../.." && pwd); MODE=$1; OUT=$2; T=$(mktemp -d "${TMPDIR:-/tmp}/banner.XXXX")
SITE=${SITE:-$R/../dyokto.github.io}
SANS=$SITE/fonts/schibsted-grotesk.woff2
MONO=$SITE/fonts/plex-mono-400.woff2
if [ "$MODE" = light ]; then BG='#F4F1EA'; INK='#121214'; SOFT='#6B665C'; RULE='#DDD7CB'
else BG='#121214'; INK='#ECE7DF'; SOFT='#8C877D'; RULE='#2A2A2D'; fi
W=1600; H=640; FACE=220; BASE=520; X0=140; GAP=226
names=(says-who who-are-you denied expired forged allowed)
labels=("says who?" "401" "403" "expired" "forged" "fine.")
lift=(0 -14 6 -6 10 -2)   # heads at slightly different heights, like a real lineup
for j in 0 1 2 3 4 5; do
  f="$R/assets/mascot/${names[j]}.png"
  magick "$f" -alpha set -fuzz 6% -fill none \
    -draw "color 0,0 floodfill" -draw "color 255,0 floodfill" \
    -draw "color 0,255 floodfill" -draw "color 255,255 floodfill" "$T/cut.png"
  if [ "$MODE" = dark ]; then
    # stamp mask: saturated pixels, grown to swallow the white 28
    magick "$f" -fuzz 22% -fill '#00FF00' -opaque '#FF5B14' -fuzz 0 -fill black +opaque '#00FF00' -fill white -opaque '#00FF00' \
      -morphology Close Square:9 -morphology Dilate Square:1 "$T/m.png"
    # recolor: paper -> BG, ink -> INK (luminance ramp), keep alpha
    magick "$T/cut.png" -colorspace gray -negate \
      \( -size 1x2 gradient:"$BG"-"$INK" \) -clut "$T/rc.png"
    magick "$T/rc.png" \( "$T/cut.png" -alpha off \) "$T/m.png" -composite \
      \( "$T/cut.png" -alpha extract \) -compose CopyOpacity -composite "$T/f.png"
  else cp "$T/cut.png" "$T/f.png"; fi
  magick "$T/f.png" -resize ${FACE}x${FACE} "$T/$j.png"
  magick -size ${FACE}x50 xc:none -font "$MONO" -pointsize 30 -fill "$INK" \
    -gravity center -annotate +0+0 "${labels[j]}" "$T/l$j.png"
done
cmd=(magick -size ${W}x${H} xc:"$BG" -stroke "$RULE" -strokewidth 2)
for y in $(seq 200 40 $BASE); do cmd+=(-draw "line 0,$y $W,$y"); done
cmd+=(-stroke none -fill "$SOFT" -font "$MONO" -pointsize 20)
n=1; for y in $(seq $BASE -40 200); do
  cmd+=(-annotate +40+$((y-10)) "$n" -annotate +$((W-60))+$((y-10)) "$n"); n=$((n+1)); done
for j in 0 1 2 3 4 5; do
  x=$((X0 + j*GAP)); cmd+=("$T/$j.png" -geometry +$x+$((BASE-FACE+${lift[j]})) -composite)
  cmd+=("$T/l$j.png" -geometry +$x+$((BASE+22)) -composite)
done
cmd+=(-fill "$SOFT" -font "$MONO" -pointsize 22 -annotate +150+64 "DYOKTO  ·  LINEUP No. 28")
cmd+=(-fill "$INK" -font "$SANS" -pointsize 96 -annotate +144+160 "Says who?")
cmd+=("$OUT")
"${cmd[@]}"
rm -rf "$T"
