# Dyokto brand

The v1 mark was generated on 2026-12-02 from a brief and cleaned up by hand. It is meant to be redrawn as the organization grows, the way the Rolling Stones tongue, Mailchimp's Freddie, and GitHub's Octocat were. A redraw may change the line, but not the things listed under "Fixed".

## The mark

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/mark-dark.png">
  <img alt="The dyokto mark: a round deadpan face with an orange 28 stamp on the right cheek" src="assets/mark-light.png" width="160">
</picture>

The officer: a round face, half-lidded and unconvinced, with an orange inspector's stamp numbered 28 on the right cheek. His one line is "says who?". The name is Greek, *dyo* (two) + *okto* (eight).

## Fixed

These survive every redraw. They are what people recognize.

1. **Silhouette**: a plain round head, very slightly taller than wide. No ears, hair, neck, or protrusions.
2. **The stamp**: a sharp-cornered orange square on the right cheek, below the right eye, about one sixth of the head's width, with "28" knocked out in white. At favicon size it is just an orange square, and the face must still read.
3. **Canonical expression**: half-lidded eyes, the right brow slightly raised, a short flat mouth. No nose. The logo always uses this face.
4. **Colors**: ink `#121214`, paper `#F4F1EA`, light ink on dark `#ECE7DF`, stamp `#FF5B14`. Nothing else in the mark. No gradients or shadows.

## Can change

The wobble and weight of the line, the exact shape of the eyes and brows, the wordmark typeface, and the expressions below.

## Logo and mascot

The canonical face is the logo. The other expressions are the mascot and never stand in for the logo, in the same way GitHub keeps the Octocat apart from the Invertocat and Go says "the gopher is not a logo".

| File | Expression | Use |
| --- | --- | --- |
| `assets/mascot/says-who.png` | says who? | default |
| `assets/mascot/who-are-you.png` | who are you? | authentication required (401) |
| `assets/mascot/denied.png` | denied | forbidden (403) |
| `assets/mascot/allowed.png` | fine. | allowed |
| `assets/mascot/expired.png` | expired | expired token or session |
| `assets/mascot/forged.png` | forged | bad signature, tampered input |

## Project marks

Each project has its own mark in `assets/projects/`: one object in ink line on paper, no fills, with one small orange square.

mustbreak is the exception. Its mark is a character, a horned god of destruction biting a stone tablet in two, drawn in solid ink with a paper outline on a transparent background. The orange square is on his forehead. Use the same file on light and dark backgrounds, and don't invert it. At favicon size, use `website/public/favicon.svg` in the mustbreak repository.

## Files

| File | Use |
| --- | --- |
| `assets/mark-light.png`, `assets/mark-dark.png` | the mark, 512 px; the light one is the org avatar |
| `assets/lockup-light.png`, `assets/lockup-dark.png` | mark and wordmark side by side |
| `assets/favicon.svg`, `assets/favicon-32.png`, `assets/favicon-16.png` | a simplified redraw for small sizes: head, two eye bars, mouth, stamp |
| `assets/banner-light.png`, `assets/banner-dark.png` | the org profile banner: the six faces in a lineup; rebuilt by `assets/src/banner.sh` |
| `assets/src/v1-sheet.jpeg` | the generated sheet everything above was cut from |

## Don't

- Use a mascot expression as the logo.
- Move the stamp, round its corners, or change its color.
- Squash, outline, or add a body, hands, or props to the head.
- Put the mark on a busy background, or recolor the ink.
