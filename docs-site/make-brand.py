#!/usr/bin/env python3
"""Make the brand files a project docs site needs from its mark in assets/projects/.

    python3 docs-site/make-brand.py NAME "One-line description" OUT_DIR [ACCENT]

Writes OUT_DIR/src/assets/mark-light.png, OUT_DIR/src/assets/mark-dark.png and
OUT_DIR/public/og.png (1200x630). Both marks have a transparent background; the
light one is drawn in ink, the dark one in light ink (BRAND.md colors), and
colored pixels are kept. A mark that is already transparent (mustbreak) is a full
color emblem with its own outline: it is used as it is, in both themes.
ACCENT is the hex color of the square on og.png, ink blue by default.
A project without a mark of its own gets the dyokto mark.
"""
import os
import sys

from PIL import Image, ImageDraw, ImageFont

INK = (0x12, 0x12, 0x14)
PAPER = (0xF4, 0xF1, 0xEA)
LIGHT_INK = (0xE6, 0xED, 0xF3)
SOFT = (0x52, 0x60, 0x6B)
HERE = os.path.dirname(os.path.abspath(__file__))
ASSETS = os.path.join(HERE, "..", "assets")


def lum(c):
    return 0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2]


def cut_out(img, ink):
    """The mark with its paper made transparent and its ink drawn in `ink`.

    Gray pixels become `ink` with an alpha from how dark they were, so the
    anti-aliased edges survive on any background. Colored pixels (a project's
    accent) are kept as they are.
    """
    lo, hi = lum(INK), lum(PAPER)
    out = Image.new("RGBA", img.size)
    src, dst = img.load(), out.load()
    for y in range(img.height):
        for x in range(img.width):
            r, g, b = src[x, y][:3]
            if max(r, g, b) - min(r, g, b) > 60:
                dst[x, y] = (r, g, b, 255)
                continue
            t = min(1.0, max(0.0, (lum((r, g, b)) - lo) / (hi - lo)))
            dst[x, y] = (*ink, round(255 * (1 - t)))
    return out


def load(src, size, ink):
    """The mark at size x size on a transparent background."""
    img = Image.open(src).convert("RGBA").resize((size, size), Image.LANCZOS)
    if img.getchannel("A").getextrema()[0] < 255:
        return img
    return cut_out(img.convert("RGB"), ink)


def save(img, path):
    if img.width > 256:
        img = img.quantize(256, method=Image.Quantize.FASTOCTREE)
    img.save(path, optimize=True)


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
    accent = sys.argv[4] if len(sys.argv) > 4 else "#0B3D91"
    src = os.path.join(ASSETS, "projects", f"{name}.png")
    if not os.path.exists(src):
        src = os.path.join(ASSETS, "mark-light.png")
        print(f"make-brand: no assets/projects/{name}.png, using the dyokto mark")
    # The homepage draws the mark at 240 CSS px; a detailed emblem needs 2x.
    size = 512 if Image.open(src).width >= 512 and src.endswith(f"{name}.png") else 256
    os.makedirs(os.path.join(out, "src", "assets"), exist_ok=True)
    os.makedirs(os.path.join(out, "public"), exist_ok=True)
    save(load(src, size, INK), os.path.join(out, "src", "assets", "mark-light.png"))
    save(load(src, size, LIGHT_INK), os.path.join(out, "src", "assets", "mark-dark.png"))

    og = Image.new("RGB", (1200, 630), (0xFF, 0xFF, 0xFF))
    big = load(src, 400, INK)
    og.paste(big, (70, 115), big)
    d = ImageDraw.Draw(og)
    size = 84
    while d.textlength(name, font=font(size)) > 640:  # long names must not run off the card
        size -= 2
    d.text((520, 234), name, font=font(size), fill=INK, anchor="ls")
    y = 270
    for line in wrap(d, desc, font(34), 610)[:5]:
        d.text((520, y), line, font=font(34), fill=SOFT)
        y += 46
    d.rectangle((520, 540, 548, 568), fill=accent)
    d.text((562, 538), f"dyokto.github.io/{name}", font=font(26), fill=INK)
    og.save(os.path.join(out, "public", "og.png"), optimize=True)
    print(f"make-brand: wrote marks and og.png for {name}")


if __name__ == "__main__":
    main()
