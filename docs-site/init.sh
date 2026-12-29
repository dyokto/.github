#!/usr/bin/env bash
# Add (or refresh) the dyokto docs site in a project repository.
#
#   docs-site/init.sh PATH/TO/REPO ["One-line description for og.png"]
#
# Without a description, the one in website/site.config.mjs is used.
#
# Copies template/ into the repository, replacing every shared file and keeping
# the project's own: website/site.config.mjs, website/public/favicon.svg,
# docs/quickstart.md and anything under website/src/custom/. Then makes the marks and og.png from
# assets/projects/NAME.png. Run `npm install` in website/ afterwards to refresh
# package-lock.json.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
repo="$(cd "$1" && pwd)"
desc="${2:-}"
name="$(basename "$repo")"

mkdir -p "$repo/website" "$repo/.github/workflows"
rsync -a --exclude site.config.mjs --exclude public/favicon.svg "$here/template/website/" "$repo/website/"
if [ ! -f "$repo/.github/workflows/pages.yml" ]; then
  sed "s/__NAME__/$name/g" "$here/template/.github/workflows/pages.yml" > "$repo/.github/workflows/pages.yml"
fi
[ -f "$repo/website/site.config.mjs" ] || cp "$here/site.config.example.mjs" "$repo/website/site.config.mjs"
# A project with a full-color mark has its own favicon.
[ -f "$repo/website/public/favicon.svg" ] || cp "$here/template/website/public/favicon.svg" "$repo/website/public/favicon.svg"
if [ -z "$desc" ]; then
  desc="$(cd "$repo/website" && node --input-type=module -e "import c from './site.config.mjs'; console.log(c.description ?? '')")"
fi
python3 "$here/make-brand.py" "$name" "${desc:-$name}" "$repo/website"
echo "init: $name ready; edit website/site.config.mjs and docs/quickstart.md"
