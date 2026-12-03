#!/usr/bin/env python3
"""Make the brand files a project docs site needs from its mark in assets/projects/.

    python3 docs-site/make-brand.py NAME "One-line description" OUT_DIR

Writes OUT_DIR/src/assets/mark-light.png, OUT_DIR/src/assets/mark-dark.png and
OUT_DIR/public/og.png (1200x630). The dark mark is the light one with paper and
ink swapped for ink and light ink (BRAND.md colors); the orange stamp is kept.
A project without a mark of its own gets the dyokto mark.
"""
import os
import sys

from PIL import Image, ImageDraw, ImageFont

INK = (0x12, 0x12, 0x14)
PAPER = (0xF4, 0xF1, 0xEA)
LIGHT_INK = (0xEC, 0xE7, 0xDF)
SOFT = (0x57, 0x53, 0x4B)
HERE = os.path.dirname(os.path.abspath(__file__))
ASSETS = os.path.join(HERE, "..", "assets")


def lum(c):
    return 0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2]


def to_dark(img):
    lo, hi = lum(INK), lum(PAPER)
    out = img.copy()
    px = out.load()
    for y in range(out.height):
        for x in range(out.width):
            r, g, b = px[x, y][:3]
            if max(r, g, b) - min(r, g, b) > 60:  # the stamp, or anything colored
                continue
            t = min(1.0, max(0.0, (lum((r, g, b)) - lo) / (hi - lo)))
            px[x, y] = tuple(round(LIGHT_INK[i] * (1 - t) + INK[i] * t) for i in range(3))
    return out


def font(size):
    for f in (
        "/System/Library/Fonts/Supplemental/Arial Bold.ttf",
        "/System/Library/Fonts/Helvetica.ttc",
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
    ):
        if os.path.exists(f):
            return ImageFont.truetype(f, size)
    return ImageFont.load_default(size)


def wrap(draw, text, f, width):
    lines, line = [], ""
    for word in text.split():
        trial = f"{line} {word}".strip()
        if draw.textlength(trial, font=f) <= width:
            line = trial
        else:
            lines.append(line)
            line = word
    lines.append(line)
    return lines


def main():
    name, desc, out = sys.argv[1], sys.argv[2], sys.argv[3]
    src = os.path.join(ASSETS, "projects", f"{name}.png")
    if not os.path.exists(src):
        src = os.path.join(ASSETS, "mark-light.png")
        print(f"make-brand: no assets/projects/{name}.png, using the dyokto mark")
    light = Image.open(src).convert("RGB").resize((256, 256), Image.LANCZOS)
    os.makedirs(os.path.join(out, "src", "assets"), exist_ok=True)
    os.makedirs(os.path.join(out, "public"), exist_ok=True)
    light.save(os.path.join(out, "src", "assets", "mark-light.png"), optimize=True)
    to_dark(light).save(os.path.join(out, "src", "assets", "mark-dark.png"), optimize=True)

    og = Image.new("RGB", (1200, 630), PAPER)
    og.paste(Image.open(src).convert("RGB").resize((400, 400), Image.LANCZOS), (70, 115))
    d = ImageDraw.Draw(og)
    d.text((520, 150), name, font=font(84), fill=INK)
    y = 270
    for line in wrap(d, desc, font(34), 610)[:5]:
        d.text((520, y), line, font=font(34), fill=SOFT)
        y += 46
    d.rectangle((520, 540, 548, 568), fill=(0xFF, 0x5B, 0x14))
    d.text((562, 538), f"dyokto.github.io/{name}", font=font(26), fill=INK)
    og.save(os.path.join(out, "public", "og.png"), optimize=True)
    print(f"make-brand: wrote marks and og.png for {name}")


if __name__ == "__main__":
    main()
