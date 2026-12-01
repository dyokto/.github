#!/usr/bin/env bash
# Run once after creating the Dyokto org in the browser.
# Applies org settings, creates dyokto/.github, pushes this repo, renders the avatar PNG.
set -euo pipefail

ORG=dyokto
cd "$(dirname "$0")/.."

gh api "orgs/$ORG" --jq .login >/dev/null

gh api -X PATCH "orgs/$ORG" \
  -f default_repository_permission=read \
  -F members_can_create_repositories=false \
  -F web_commit_signoff_required=true \
  --jq '{default_repository_permission, members_can_create_repositories, web_commit_signoff_required}'

gh api -X PUT "orgs/$ORG/actions/permissions" \
  -f enabled_repositories=all -f allowed_actions=selected
gh api -X PUT "orgs/$ORG/actions/permissions/selected-actions" \
  -F github_owned_allowed=true -F verified_allowed=true
gh api -X PUT "orgs/$ORG/actions/permissions" \
  -f enabled_repositories=all -f allowed_actions=selected -F sha_pinning_required=true \
  || echo "warn: sha_pinning_required not accepted by the API; set it in Settings > Actions" >&2

if ! gh repo view "$ORG/.github" >/dev/null 2>&1; then
  gh repo create "$ORG/.github" --public \
    --description "Organization profile and shared rules for Dyokto" \
    --source . --remote origin --push
else
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$ORG/.github.git"
  git push -u origin main
fi

rsvg-convert -w 512 assets/logo.svg -o logo.png
echo "done. Upload logo.png as the org avatar: https://github.com/organizations/$ORG/settings/profile"
echo "Also set 'Require two-factor authentication' in Settings > Authentication security (no API)."
