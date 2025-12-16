#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

require_cmd gh

mode="${1:-}"
if [[ "$mode" != "deliver" && "$mode" != "explore" ]]; then
  echo "Usage: $0 <deliver|explore>"
  exit 1
fi

# Opens the issue chooser in the browser filtered by template, which is the fastest
# cross-platform way without worrying about YAML template rendering in CLI.
repo="$(gh repo view --json nameWithOwner -q .nameWithOwner)"

case "$mode" in
  deliver) template="deliver.yml" ;;
  explore) template="explore.yml" ;;
esac

url="https://github.com/${repo}/issues/new?template=${template}"
echo "Opening: $url"
gh browse "$url"
