#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

require_cmd gh
require_cmd git

issue="${1:-}"
if [[ -z "$issue" ]]; then
  echo "Usage: $0 <issue-number>"
  exit 1
fi

current_branch="$(git branch --show-current)"
default_branch="$(gh repo view --json defaultBranchRef -q .defaultBranchRef.name)"

title="$(gh issue view "$issue" --json title -q .title)"
body="Closes #${issue}

## Summary
-

## Verification
- [ ] Checks pass
- [ ] Manual verification (if needed)
"

echo "Creating PR from '$current_branch' into '$default_branch'"
gh pr create --title "$title" --body "$body" --base "$default_branch" --head "$current_branch"
