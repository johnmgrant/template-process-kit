# Auto-linking to branches and PRs

## Link PRs to Issues (works everywhere)

When opening a PR, include one of these keywords in the PR description:

- `Closes #123`
- `Fixes #123`
- `Resolves #123`

GitHub will automatically link the PR and close the issue when merged.

This repo includes a PR template that prompts for this.

## Link branches to issues

GitHub can show an issue's "Development" section with linked branches/PRs when:
- the issue belongs to the same repo, and
- you use the UI's "Create a branch" from the issue **or**
- you use branch names that include the issue number, and/or PRs reference the issue (most reliable)

This kit provides `scripts/branch-from-issue.sh` and `scripts/pr-from-issue.sh`
to standardize both.

## Recommended branch formats (labels-first)

Even though you prefer labels over naming, branch naming is still useful for linking.
These scripts use:

- `work/issue-123`
- `work/issue-123-explore`

You can change this in `scripts/lib.sh`.
