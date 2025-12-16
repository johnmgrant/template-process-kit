#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

require_cmd gh

# Creates labels if they don't exist. Safe to re-run.
labels=(
  "deliver:0d7d00:Defined outcome, minimal branching"
  "explore:1f6feb:Time-boxed investigation, ends with a decision"
  "parking-lot:6e7681:Captured idea not in scope"
)

for item in "${labels[@]}"; do
  IFS=":" read -r name color desc <<< "$item"
  if gh label list --json name --jq ".[] | select(.name=="$name") | .name" | grep -qx "$name"; then
    echo "Label exists: $name"
  else
    echo "Creating label: $name"
    gh label create "$name" --color "$color" --description "$desc"
  fi
done
