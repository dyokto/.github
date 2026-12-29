# Project docs sites

Every dyokto project publishes its docs at `https://dyokto.github.io/<name>/`, built from the Markdown in its own repository, with the quick start on the homepage. This directory holds the shared template and the script that installs it.

## What a site has

- The homepage: what the project does, its status, then the quick start rendered from `docs/quickstart.md`, the list of every other page, and how releases are signed and vulnerabilities reported.
- One page per repository Markdown file listed in `website/site.config.mjs`. `website/scripts/sync-docs.mjs` copies them into the site at build time, so GitHub and the site show the same text. Each page has an "Edit page" link to the source file.
- Search (Pagefind), light and dark themes, copy buttons, a sitemap, canonical URLs, an Open Graph image and a 404 page with the mascot.
- Each page as plain Markdown at `<page>.md`, an index at `llms.txt` and every page in one file at `llms-full.txt` ([llmstxt.org](https://llmstxt.org/)).
- `.github/workflows/pages.yml`: builds on every pull request, checks internal links and anchors offline with lychee, runs the quick start, and deploys from `main` only.

It is [Astro Starlight](https://starlight.astro.build/), the same as the visado site. Material for MkDocs was ruled out (maintenance mode, end of life 2027-05-05), Zensical is still 0.1.x, and mdBook has no install tabs or llms.txt.

## Add it to a repository

```sh
docs-site/init.sh ../saysno "One-line description for the Open Graph image"
cd ../saysno/website && npm install && npm run build
```

`init.sh` copies `template/` into the repository and makes the marks and `og.png` from `assets/projects/<name>.png` (the dyokto mark when the project has none). It never overwrites `website/site.config.mjs`, `website/public/favicon.svg`, `docs/quickstart.md` or an existing `.github/workflows/pages.yml`, so re-running it updates the shared files only.

Then:

1. Fill in `website/site.config.mjs`; [site.config.example.mjs](site.config.example.mjs) explains every field.
2. Write `docs/quickstart.md` (below).
3. In `.github/workflows/pages.yml`, add the source paths the quick start builds under `# __SOURCE_PATHS__`, and replace `# __TOOLCHAIN__` with the setup step the quick start needs (`actions/setup-go`, the Rust toolchain, Zig), pinned to the same SHA as the repository's `ci.yml`.
4. Link the quick start and the site from the README.
5. After the pull request merges, set **Settings → Pages → Source** to **GitHub Actions** and the repository's website to the site URL:

   ```sh
   gh api -X POST repos/dyokto/<name>/pages -f build_type=workflow   # or -X PUT if Pages is already on
   gh repo edit dyokto/<name> --homepage https://dyokto.github.io/<name>/
   ```

## Writing `docs/quickstart.md`

The quick start takes a reader from nothing to one denied and one allowed result, with every output shown as it appears. It is the page most readers see, and CI runs it.

1. One paragraph: what the reader will have done at the end, and what they need (Docker, Go, nothing).
2. `## Install`, with one `### <method>` per way to install between `<!-- tabs -->` and `<!-- /tabs -->`. The site shows them as tabs and remembers the choice across pages and projects; GitHub shows them as headings. Only list methods that exist for the latest release.
3. A `--version` (or equivalent) check with its output.
4. The negative case first: the request, token or file that must be refused, and the output that says why. Then the change that makes it pass, and the passing run.
5. `## Verify a release`: the real `cosign verify-blob` command for this project's release workflow, and `gh attestation verify` where the release has provenance.
6. `## Next`: two to four pages to read next.

Commands whose output matters go in ```` ```console ```` blocks, each command after a `$` prompt; the copy button copies only the commands. `website/scripts/quickstart-test.mjs` runs every such block from the repository root and fails when an exit code or output differs:

- `...` on its own line matches any number of lines, and `[..]` matches any text within a line.
- `<!-- test: exit=1 -->` on the line before a block expects that exit code from its last command; `exit=nonzero` accepts any failure, for codes that differ between platforms (curl exits 56 on macOS and 7 on Linux for a refused CONNECT).
- `<!-- test: skip -->` skips a block, for commands that need network, a cloud account or a release download.
- A command with no output to show (a build, a server started with `&`) goes in a ```` ```sh ```` block without the prompt, because markdownlint (MD014) rejects a `console` block whose commands print nothing. Put `<!-- test: run -->` before it to have CI run it too; a `sh` block without that marker is not run.
- `quickstart` in `site.config.mjs` sets a setup command (usually the build), what to add to `PATH`, and replacements applied to both sides, such as versions.

The quick start runs from the repository root, so add any directory it creates (build output, keys, downloads) to `.gitignore`.

Prefer the repository's own fixtures over invented examples, so the page and the tests share one source. Do not put timings in the quick start unless CI measures them.

## Changing the template

Change `template/`, then re-run `init.sh` in each repository and open one pull request per repository. Keep anything project-specific out of `template/`: it belongs in `site.config.mjs`, or in a file named by its `css` field.
