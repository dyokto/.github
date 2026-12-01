#!/usr/bin/env bash
# Apply rulesets/main.json to a Dyokto repository, with that repository's required checks.
# Org-level rulesets need GitHub Team; on Free each public repository carries its own.
#
#   scripts/apply-ruleset.sh dyokto/zopa "test" "lint"
set -euo pipefail

repo=${1:?usage: apply-ruleset.sh OWNER/REPO [CHECK...]}
shift
cd "$(dirname "$0")/.."

checks=$(printf '%s\n' "$@" | jq -R 'select(length > 0) | {context: .}' | jq -s .)
body=$(jq --argjson checks "$checks" \
  '.rules |= map(if .type == "required_status_checks" then .parameters.required_status_checks = $checks else . end)' \
  rulesets/main.json)

id=$(gh api "repos/$repo/rulesets" --jq '.[] | select(.name == "main") | .id')
if [ -n "$id" ]; then
  printf '%s' "$body" | gh api -X PUT "repos/$repo/rulesets/$id" --input - --jq '.name + " updated"'
else
  printf '%s' "$body" | gh api -X POST "repos/$repo/rulesets" --input - --jq '.name + " created"'
fi
