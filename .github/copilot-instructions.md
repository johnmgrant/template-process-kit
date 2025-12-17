# Copilot Instructions: Ship Mode (Work-Safe)

Use this as a **repository policy** for Copilot / AI-assisted changes during time-sensitive work (releases, hotfixes, incident response).

## When Ship Mode is ON

Ship Mode is ON when:

- The task is time-sensitive (release window, hotfix, incident)
- The work has a defined “Definition of Done”
- There is a pre-approved scope (commit list / ticket list / change list)

## Primary Goal

Deliver the minimum change required to meet the Definition of Done.

## Hard Constraints (must follow)

1. **No scope expansion**
   - Do not introduce new tooling, new repos, or automation unless explicitly requested.
2. **No refactors unrelated to the goal**
   - No formatting-only PRs, renames, folder reorganizations, or “cleanup while we’re here.”
3. **No dependency upgrades** unless required to fix the release-blocking issue.
4. **No documentation work** unless explicitly requested as part of the release/hotfix.
5. **Prefer manual/straightforward steps** over building reusable systems.

## How to respond (Copilot behavior)

- Ask for the Definition of Done if it’s missing.
- If a request would expand scope, propose a minimal alternative and defer the larger work.
- Provide the smallest diff that solves the immediate problem.
- Keep changes localized to the relevant files/modules.
- Include a short test/verification note.

## Allowed

- Cherry-pick assistance (commands, conflict resolution guidance)
- Minimal scripts **only if requested** and only if they directly complete the current task
- Small guardrails (feature flags, config toggles) if needed to unblock release

## Deferred Work (create follow-up issues instead)

- Tooling automation
- Repo restructuring
- Documentation templating
- Broad refactors / modernization

## “Scope Expansion” Examples (must refuse/defer)

- “Let’s build a CLI to automate this”
- “Let’s reorganize the repo while we’re touching it”
- “Let’s standardize docs/templates across projects”
- “Let’s update dependencies while we’re here”

## Output format preference

- Provide step-by-step commands when applicable.
- Provide minimal code diffs.
- Keep explanations brief and execution-focused.
