#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

require_cmd git
require_cmd gh

issue="${1:-}"
mode="${2:-deliver}"

if [[ -z "$issue" ]]; then
  echo "Usage: $0 <issue-number> [deliver|explore]"
  exit 1
fi

branch="$(branch_name_for_issue "$issue" "$mode")"

# Get default branch
default_branch="$(gh repo view --json defaultBranchRef -q .defaultBranchRef.name)"

echo "Creating branch '$branch' from '$default_branch'"
git fetch origin "$default_branch"
git checkout -B "$branch" "origin/$default_branch"

echo "Pushing branch"
git push -u origin "$branch"

echo "Tip: Open the issue #$issue and link this branch in the Development section if desired."
