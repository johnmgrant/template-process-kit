# GitHub Projects (v2) support (optional)

Some environments only support Issues; others use Projects. This kit supports both:

- **Issues**: always on, via templates + labels
- **Projects (v2)**: optional automation that adds issues/PRs to a project

## Option A: Add issues to a Project automatically (recommended)

This repo includes:
- `.github/workflows/add-to-project.yml`

It will add new issues (and PRs) to a Project when they get the `deliver` or `explore` label.

### Setup

1) Create a GitHub Project (v2) and copy its **Project ID** (node id).
2) Create a fine-grained PAT (or GitHub App token) with:
   - access to the target repo(s)
   - permission to read/write Projects for the owner (user/org)

3) Set repo secrets / variables:

- Secret: `PROJECTS_TOKEN`  (PAT)
- Variable: `PROJECT_ID`    (Project v2 node id)

Optional filters:
- Variable: `PROJECT_OWNER` (org/user login, if needed)
- Variable: `PROJECT_ADD_PR` = `true` (default true)
- Variable: `PROJECT_ADD_ISSUE` = `true` (default true)

### Notes

- Projects v2 uses GraphQL APIs. The workflow uses `gh api graphql`.
- If your workplace doesn't allow Projects, just don't enable this workflow.
