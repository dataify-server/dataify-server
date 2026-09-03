#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
readme="$repo_root/README.md"
github_user="dataify-server"

fail() {
  echo "ERROR: $*" >&2
  exit 1
}

require_text() {
  local text="$1"
  grep -Fq "$text" "$readme" || fail "README is missing: $text"
}

forbid_text() {
  local text="$1"
  if grep -Fq "$text" "$readme"; then
    fail "README contains obsolete text: $text"
  fi
}

command -v curl >/dev/null || fail "curl is required"
command -v python3 >/dev/null || fail "python3 is required"

repos_json="$(curl --fail --silent --show-error \
  "https://api.github.com/users/$github_user/repos?per_page=100&type=public")"

public_repos="$(printf '%s' "$repos_json" | python3 -c \
  'import json, sys; print("\n".join(sorted(repo["name"] for repo in json.load(sys.stdin))))')"
repo_count="$(printf '%s\n' "$public_repos" | awk 'NF { count++ } END { print count + 0 }')"
(( repo_count > 0 )) || fail "GitHub returned no public repositories"

while IFS= read -r repo; do
  [[ -n "$repo" ]] || continue
  require_text "https://github.com/$github_user/$repo"
done <<<"$public_repos"

require_text "https://doc.dataify.com"
require_text '@dataify/dataify-mcp'
require_text 'dataify-mcp-cli'
require_text 'pip install dataify-sdk'
require_text 'npm install dataify-sdk'
require_text 'dataify-sdk-java'
require_text 'dataify-quickstart-templates'
require_text 'DATAIFY_API_TOKEN'
require_text 'query_scraper_task_status'
require_text 'getTaskStatus'
require_text 'TaskStatus'

forbid_text 'https://docs.dataify.com'
forbid_text '@dataify/cli'
forbid_text 'pip install dataify-mcp'
forbid_text 'from dataify import DataifyClient'
forbid_text 'async-first'
forbid_text '140+ tools'
forbid_text 'DATAIFY_MCP_TOKEN'

curl --fail --silent --show-error --location --output /dev/null \
  "https://doc.dataify.com"
curl --fail --silent --show-error --output /dev/null \
  "https://registry.npmjs.org/%40dataify%2Fdataify-mcp/latest"
curl --fail --silent --show-error --output /dev/null \
  "https://registry.npmjs.org/dataify-mcp-cli/latest"
curl --fail --silent --show-error --output /dev/null \
  "https://registry.npmjs.org/dataify-sdk/latest"
curl --fail --silent --show-error --output /dev/null \
  "https://pypi.org/pypi/dataify-sdk/json"

echo "README validation passed for $repo_count public repositories."
