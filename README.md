# skills

Shared AI agent rules and skills for new projects. One `.ai/` folder that Claude Code, Codex, Cursor and other agents read through `CLAUDE.md` and `AGENTS.md`. No copies per tool.

Less is more: every rule and skill is short, and each fact lives in one file.

## Install

Clone this repo once:

```bash
gh repo clone <owner>/skills ~/skills
```

Then, in each project:

```bash
~/skills/install.sh path/to/project
```

This:

- copies `.ai/INDEX.md`, `.ai/rules/` and `.ai/skills/` into the project,
- creates `.ai/project.md` (only if it does not exist): fill in the base branch, checks, how to run the app and how releases work,
- adds `@.ai/INDEX.md` to `CLAUDE.md` and a pointer to it in `AGENTS.md`, creating them if needed.

Commit the result with the project.

**Update** a project to the latest version: `git -C ~/skills pull && ~/skills/install.sh path/to/project`. Shared files are overwritten; `.ai/project.md` is kept. Put anything project-specific in `.ai/project.md` or in new files, never in the shared ones.

**Slash commands (optional):** agents find skills through `.ai/INDEX.md`, so asking "create a PR" just works. For Claude Code `/create-pr` style commands, add `--link-claude`: it creates a single link `.claude/skills -> ../.ai/skills`, not a copy.

## Layout

```
.ai/
  INDEX.md          entry point: which rule or skill to read when
  project.md        this project's settings (template)
  rules/            always apply
  skills/           read when the task matches
install.sh
```

## Rules

Always on. Skills link to them instead of repeating them.

| Rule | What it says |
| --- | --- |
| `lean-code` | Make the smallest complete change: skip what nobody asked for, reuse what exists, delete before adding. Lists what never to cut (validation, data safety, security, accessibility, tests). |
| `no-broken-windows` | Every flaw found while working is fixed (in scope), filed as an issue (out of scope) or dismissed with a reason. Never left as a TODO or a note. Defines the four finding groups: Issue, Gap, Pattern drift, Lean. |
| `git-workflow` | No force push, rebase, squash or amending pushed commits. Branch `feature/<issue>-<slug>`, PR-only merges. Commits are `#<issue> <title>` with optional bullets, no `feat:`/`fix:` prefixes. |
| `docs-upkeep` | When work proves an instruction wrong, verify it and fix it in the one file that owns it. |
| `models-and-effort` | Before writing code, check the model and effort the issue lists and stop to ask the user to switch when either differs (never switch by delegating the main work). How to pick a model and effort per step, and habits: raise effort before changing model, Sonnet for support work, no `xhigh`/`max` unless asked. |

## Skills

| Skill | What it does |
| --- | --- |
| `create-issue` | Writes a GitHub issue for the developer who implements it: context, scope, acceptance criteria and where to change (files, code to reuse, tests), and which model and effort to use for each step. Has variants for bugs, vague features (problem, must have, out of scope, given/when/then) and findings. |
| `implement-issue` | Takes an issue to a reviewed PR: stops if the session runs a different model than the issue lists, execution checklist in the issue body with proof per item, failing test first for bugs, a browser test with `qa` before the PR, PR through `create-pr`, then a review by a separate agent with `review-pr`. |
| `create-pr` | Runs the project's checks, then opens a PR with a Summary, an Agent test plan (commands already run and checked) and a Test plan (product steps for a person). |
| `review-pr` | Reviews a PR, a branch or the current diff against its context: real issues, gaps, pattern drift, code that could be smaller, security and performance. Says which findings block, and ends with `Ready to merge: yes/no`. |
| `qa` | Tests the change as a user, with a screenshot per test and a pass/fail table. Loads one reference for the surface: `web` (browser), `ui-states` (every state at every screen size) or `mobile` (iOS/Android via agent-device). |
| `release` | Collects what merged since the last tag, proposes the version and release notes, and after approval tags and publishes a GitHub release. |
| `publish-safety-check` | Scans commits or staged changes for secrets, machine details and personal data before pushing or making a repo public. Can install a pre-commit/pre-push guard. |
