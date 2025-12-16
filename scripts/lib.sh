#!/usr/bin/env bash
set -euo pipefail

# Branch name format (edit to taste)
branch_name_for_issue() {
  local issue="$1"
  local mode="${2:-work}"
  case "$mode" in
    deliver) echo "work/issue-${issue}" ;;
    explore) echo "work/issue-${issue}-explore" ;;
    *) echo "work/issue-${issue}" ;;
  esac
}

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || { echo "Missing required command: $1"; exit 1; }
}
