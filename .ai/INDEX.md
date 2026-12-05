# AI instructions

Read `.ai/project.md` first: it holds this project's settings (base branch, checks, how to run the app) and wins over the defaults below.

## Rules (always apply)

| Rule | What it covers |
| --- | --- |
| `.ai/rules/lean-code.md` | Smallest complete change. Less is more. |
| `.ai/rules/no-broken-windows.md` | Every flaw you find ends fixed, filed or dismissed. |
| `.ai/rules/git-workflow.md` | Branches, commits and PRs. No history rewrites. |
| `.ai/rules/docs-upkeep.md` | Fix these instructions when work proves them wrong. |
| `.ai/rules/models-and-effort.md` | Which model and effort to run work on, and when to stop and ask to switch. |

## Skills (read the file when the task matches)

| When the user asks to... | Read |
| --- | --- |
| create, file or update an issue, or scope a feature | `.ai/skills/create-issue/SKILL.md` |
| implement, work or pick up an issue, or fix a bug | `.ai/skills/implement-issue/SKILL.md` |
| open or update a pull request | `.ai/skills/create-pr/SKILL.md` |
| review a PR, a branch or the current diff | `.ai/skills/review-pr/SKILL.md` |
| test, QA, smoke test, check the UI or a mobile app | `.ai/skills/qa/SKILL.md` |
| cut a release, tag a version, write release notes | `.ai/skills/release/SKILL.md` |
| check that changes are safe to push or publish | `.ai/skills/publish-safety-check/SKILL.md` |

A skill invoked by name (`/create-pr`, "run create-pr") means the same file.
