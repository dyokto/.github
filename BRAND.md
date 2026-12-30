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

Each project has its own mark in `assets/projects/`, and it does not have to look like the officer. A mark should fit its project. The rules above cover the dyokto mark only.

There are two kinds:

- **Emblem**: a character that carries the project's idea. It has a light outline on a transparent background, so one file works on light and dark pages. Don't recolor or invert it. Ink, paper and stamp orange are the default palette; a project can have its own, listed below. New marks are of this kind.
- **Line mark**: one object in ink line on paper, no fills, with one small orange square. Only archived projects still have one.

| Emblem | Character | Palette |
| --- | --- | --- |
| mustbreak | a horned god of destruction biting a stone tablet in two, with the orange square on his forehead | ink, paper, stamp orange |
| opa-authzen-plugin | a Viking (OPA) meditating (Auth*ZEN*) in front of his round shield | navy `#0D152B`, copper `#D35A04`, cream `#F6F0E0`, teal `#00A692` |
| portero | a polar bear who is both a doorman and a goalkeeper (Spanish *portero* means both), filling his goal | dark green `#0F2A1D`, green `#1F7A4D`, yellow `#F2B705`, cream `#F6F0E0` |
| omega | a ram judge whose horns form an Ω | dark wine `#2B0A14`, wine `#8C1C36`, gold `#D9A02B`, cream `#F6F0E0` |
| y509 | the missing link, an ape-man, looking at the broken link in his chain | dark brown `#24140C`, brown `#8A5230`, sky blue `#4DB6E2`, cream `#F6F0E0` |
| wimsey | a gentleman detective cat (Lord Peter Wimsey) inspecting a luggage tag | dark plum `#24102B`, plum `#6B3A7A`, mustard `#DDA62B`, cream `#F6F0E0` |
| visado | a walrus border officer about to stamp a passport (Spanish *visado*, a visa) | dark burgundy `#2A0F14`, burgundy `#7A2433`, pale blue `#9CC9DC`, cream `#F6F0E0` |
| laissez | a rooster train conductor punching a ticket (French *laissez-passer*, a travel pass) | navy `#101B3B`, royal blue `#2F5BC4`, red `#D8432F`, cream `#F6F0E0` |
| trueque | a raccoon trader swapping a big key for a small one (Spanish *trueque*, barter) | dark teal `#0E2A2E`, turquoise `#2FA7A0`, terracotta `#CC6240`, cream `#F6F0E0` |
| saysno | Enma, the judge of the underworld, crossing his arms in the Japanese sign for "no" | near-black `#1C1014`, crimson `#B3262E`, jade `#3E9C7C`, cream `#F6F0E0` |
| respell | a fox wizard behind a human mask: a new spelling, or a new spell | dark violet `#1E1238`, violet `#6A4BC4`, orange `#F0802B`, cream `#F6F0E0` |
| spiffe-compliance-checker | a heron tailor holding up a tape measure: it measures you against the spec | charcoal `#23242B`, grey `#6F7685`, rose `#D9577A`, cream `#F6F0E0` |
| mcp-opa-authz | a small robot in the opa-authzen-plugin Viking's helmet and pose, with one eye open to ask | the Viking's |
| demo | a penguin demonstrating: his placard has five stamps, one for each project in the demo | dark navy `#171C2C`, yellow `#F6C21C`, orange `#F07F2E`, cream `#F6F0E0` |

For every project mark:

1. It must be recognizable at 40 px. An emblem also needs a simplified redraw for 16 and 32 px, kept as `website/public/favicon.svg` in the project's repository.
2. No text in the mark.
3. It must not copy or resemble the logo of a project it works with. The OPA logo is a horned helmet, so the opa-authzen-plugin Viking never gets horns.
4. The docs site takes its accent color from the emblem, but not a red or a green: those mean deny and allow.

## Files

| File | Use |
| --- | --- |
| `assets/mark-light.png`, `assets/mark-dark.png` | the mark, 512 px; the light one is the org avatar |
| `assets/lockup-light.png`, `assets/lockup-dark.png` | mark and wordmark side by side |
| `assets/favicon.svg`, `assets/favicon-32.png`, `assets/favicon-16.png` | a simplified redraw for small sizes: head, two eye bars, mouth, stamp |
| `assets/banner-light.png`, `assets/banner-dark.png` | the org profile banner: the six faces in a lineup; rebuilt by `assets/src/banner.sh` |
| `assets/src/v1-sheet.jpeg` | the generated sheet everything above was cut from |

## Don't

For the dyokto mark:

- Use a mascot expression as the logo.
- Move the stamp, round its corners, or change its color.
- Squash, outline, or add a body, hands, or props to the head.
- Put the mark on a busy background, or recolor the ink.
