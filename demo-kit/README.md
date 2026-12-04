# README demos

Every dyokto repository opens its README with a terminal demo recorded by [vhs](https://github.com/charmbracelet/vhs). This directory is the kit: copy `demo/` into the repository root, then write that repository's `demo/demo.tape` and `demo/setup.sh`.

## Layout

| File | Owner | What it is |
| --- | --- | --- |
| `demo/style/common.tape` | kit | shell, font, size, frame rate, wait pattern |
| `demo/style/dark.tape`, `demo/style/light.tape` | kit | the two terminal themes, in the colors from [BRAND.md](../BRAND.md) |
| `demo/render.sh` | kit | renders `demo.tape` once per theme into `demo-dark.gif` and `demo-light.gif`, then runs `gifsicle -O3` |
| `demo/demo.tape` | repository | what the viewer sees |
| `demo/setup.sh` | repository | sourced while hidden: builds the binary, prepares fixtures, starts local servers, defines `demo_cleanup` |
| `demo/demo-dark.gif`, `demo/demo-light.gif` | generated | committed |
| `.github/workflows/demo.yml` | repository | from [workflow-templates/demo.yml](../workflow-templates/demo.yml) |

Change files marked "kit" here first and copy them out, so every demo keeps the same look.

## Rules

1. **One story, under 30 seconds.** Show the failure the tool exists for, then the fix or the deny. Leave the full surface to the docs.
2. **Nothing leaves the machine.** Fixtures from `testdata/`, servers on loopback started by `setup.sh`. A demo that needs the network, a cloud account or Docker is not reproducible in CI.
3. **Same output every render.** Pin clocks (`--at`, fixed `iat`), ports and generated keys. A value that changes per run (a timestamp, a random ID) changes the GIF and hides real changes in review.
4. **Hide the setup, then wait for it.** `setup.sh` runs between `Hide` and `Show`, and the tape waits for a marker it prints (`echo "SETUP""_OK"`, split so the typed line does not match). A setup that fails never prints it, so the render fails instead of recording a broken demo. Send build output to a log and print its tail only on failure: a long build (`go: downloading` on a cold module cache in CI, cargo warnings even with `-q`) scrolls the marker out of what `Wait+Screen` reads, and the render times out.
5. **Wait, do not guess.** After each command, `Wait` until the prompt is back (`Set WaitPattern` in `common.tape` matches the orange `$` prompt), then `Sleep` for reading time: about 1 s per 10 lines of output, at least 3 s on the last screen. `Wait+Screen /regex/` only sees the top of the buffer once output scrolls, so match what stays on screen, or use plain `Wait`.
6. **Set lines first.** vhs ignores a `Set` that comes after any other command. A demo that needs another size sets `Width` and `Height` on the first lines of `demo.tape`.
7. **Clean up.** End the tape with a hidden `demo_cleanup` that stops servers and removes temporary files, then a plain `Wait` so it finishes before vhs exits. Start servers as plain background jobs, never `disown` or `nohup`: if vhs exits first, the shell's SIGHUP still stops them, and the next render does not find its port taken. Define `demo_cleanup` before starting anything, and call it when setup fails.
8. **Size budget.** Each GIF under 1 MB for a CLI and under 3 MB for a TUI. Shorten the story before lowering the resolution.

## README

Put the demo right after the one-line description and badges, before Install:

```html
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="demo/demo-dark.gif">
  <img alt="saysno check on a GitHub Actions token: the name-form trust policy fails on sub and saysno prints the immutable-ID pattern to use; the fixed policy is ALLOWED" src="demo/demo-light.gif" width="800">
</picture>
```

The alt text says what happens in the demo, not "demo". GitHub does not play `.mp4` or `.webm` from a repository path, so the README uses GIFs.

## Render

```bash
make demo-gif           # both themes, where the repository has a Makefile
demo/render.sh          # the same
demo/render.sh dark     # one theme, while writing the tape
```

It needs vhs v0.12.1 with ttyd, ffmpeg, a Chrome, [JetBrains Mono](https://www.jetbrains.com/lp/mono/) (the font vhs-action installs) and, optionally, gifsicle. On macOS: `brew install vhs gifsicle && brew install --cask font-jetbrains-mono`.

## CI

`.github/workflows/demo.yml` renders the demo on pull requests that touch `demo/` or the code it runs and uploads the GIFs as an artifact. The job fails when the setup or a command breaks, so a demo cannot silently drift from the code. CI does not commit the GIFs: dyokto does not push to `main` from workflows, and every commit needs a sign-off. Re-render and commit them in the pull request that changes the output.

## Known vhs v0.12.1 issues

- vhs v0.12.0 plays the whole tape, prints "Creating ..." and exits 0 without writing the GIF. `render.sh` deletes each GIF before rendering, checks that the new one starts with `GIF8` and ends with `;`, and refuses another vhs version in CI.
- At the default 50 fps, frames are dropped and the GIF plays up to three times too fast ([vhs#88](https://github.com/charmbracelet/vhs/issues/88)). `common.tape` sets 25 fps, measured at 99% of real time.
- `Wait+Screen` reads the top of the buffer, not the visible screen, once output has scrolled.
- vhs trims the trailing space of the line `Wait` checks, so the prompt pattern is `/^\$\s*$/`, not `/\$ $/`.
- vhs v2 (unreleased as of 2026-12) replaces ttyd and Chrome with a built-in terminal and needs vhs-action v3. When it ships, update `render.sh`, the workflow and every repository in one pass, and look at each TUI demo again: box drawing is rendered differently.

## Prior art

The kit takes [atuin](https://github.com/atuinsh/atuin/tree/main/demos)'s shared `Source`d settings and per-theme renders, [posting](https://github.com/darrenburns/posting/tree/main/demo)'s offline fake servers and throwaway state, [huh](https://github.com/charmbracelet/huh)'s hidden build and cleanup, [scmpuff](https://github.com/mroth/scmpuff/tree/main/docs/demo)'s `Require` and `gifsicle -O3`, and [ntcharts](https://github.com/NimbleMarkets/ntcharts)' `vhs validate` before rendering.
