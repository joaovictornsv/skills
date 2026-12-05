---
name: implement-issue
description: Implement a GitHub issue through an execution checklist kept in the issue body, with proof per item, a PR, and a review by a separate agent before it counts as ready. Use when the user asks to implement, work, pick up or fix an issue or a bug.
---

# implement-issue

Turn an issue into a reviewed PR. The issue body is the tracker, not comments. Follow `.ai/rules/git-workflow.md`, `lean-code.md` and `no-broken-windows.md`. Running this skill is the user's request for this issue's commits and pushes.

## 1. Start

1. `git status`. If the tree is dirty, stop and ask.
2. Update the base branch from `.ai/project.md` with `git pull --ff-only`, then `git checkout -b feature/<N>-<short-slug>`.
3. `gh issue view N --json title,body` and assign yourself: `gh issue edit N --add-assignee "$(gh api user --jq .login)"`.
4. No issue yet? Create it with `create-issue` first.
5. Read the issue's **Models and Effort** section. If this session runs a different model than the one listed for the step you are about to do, stronger or weaker, stop and ask the user to switch. No section yet? Add it as `create-issue` describes, then check.

## 2. Checklist in the issue body

Append it, keeping the original text. Reuse an existing one; refine it only when it is stale.

```markdown
## Execution checklist

- [ ] (TODO) (CODE) <specific behavior>. Proof: <file or check>.
- [ ] (TODO) (TEST) Tests for <behavior>, or (SKIP) Reason: <why>.
- [ ] (TODO) (VERIFY) Checks from `.ai/project.md`.
- [ ] (TODO) (QA) Browser test with `qa`. Proof: the last line of the report, or (SKIP) Reason: <why>.
- [ ] (TODO) (PR) Open the PR.
- [ ] (TODO) (REVIEW) Review gate. Proof: the review's last line, what was dismissed and the issues filed.
```

States: `(TODO)`, `(IN PROGRESS)`, `[x] (DONE) … Proof: …`, `(BLOCKED) … Reason: …`, `[x] (SKIP) … Reason: …`.

Save with `gh issue view N --json body -q .body > <tmp>`, edit, `gh issue edit N --body-file <tmp>`.

## 3. Execute

Item by item: mark it `(IN PROGRESS)`, do it, put the proof on the line, mark it `(DONE)`. Sync the body as you go. A blocked item gets `(BLOCKED)` with a reason; move on to what does not depend on it.

- Before each code item, read the files it touches and copy their patterns.
- **For a bug, write a failing test that reproduces it first**, then fix it at the root.
- Commit as you go, one logical change per commit.

## 4. Browser test

Test the change as a user before the PR exists. Run the `qa` skill on the issue's acceptance criteria and the steps the diff could have broken nearby.

- **Surface:** a web app runs in the browser (`qa/references/web.md`, plus `ui-states.md` for layout changes). A mobile app uses `mobile.md`. Get the run command and URL from `.ai/project.md`.
- **App will not run:** mark `(BLOCKED)` with the reason. Do not skip it silently.
- **No user-facing change:** `(SKIP) Reason: no user-facing change.`
- **Failures:** a failure in scope is fixed as a new commit, and the failed tests run again. A failure out of scope is filed (`no-broken-windows.md`). This overrides the "wait for approval" step in `qa`: running this skill is the request to fix this issue's commits.
- **Proof:** the report table, and the `QA passed` or `QA failed` line on the `(QA)` item. The PR does not open until QA passed or was skipped.
- Tick the PR's Test plan steps this run actually covered (`create-pr`).

## 5. PR

Run the checks and report the real output. Then open the PR with `create-pr`, with `Closes #N`, and put its URL on the `(PR)` line.

## 6. Review gate

The PR is not ready until an agent that did not write it has read it. The gate looks for what would hurt a user or mislead the next change. It does not make the PR perfect.

1. Start a separate agent with fresh context. Give it only the PR number and tell it to follow `.ai/skills/review-pr/SKILL.md` and change no code. If you cannot start one, say so and stop; never review your own work instead.
2. Weigh each finding by what it costs if it stays. The reviewer's last line does not decide this: a `no` whose findings are all small is a pass.

   | The finding | Do |
   | --- | --- |
   | **Blocks:** a user would meet it (a wrong result, lost data, a security hole, a failing check), an acceptance criterion of the issue is not met, or a rule or a skill would send the next agent wrong. | Fix it. |
   | **Small:** true, and nobody would meet it. | Fix it when that is a few lines inside the diff. Otherwise dismiss it in one line. |
   | **Outside the issue.** | File it when it would be worth an issue with no review running (`no-broken-windows.md`). Otherwise dismiss it. |

   List filed issues and dismissals in the PR body under `## Found along the way`.
3. Push fixes as new commits. Only a fix for a blocking finding in the code gets a second round, and it goes to the same reviewer, continued, not to a new one. A fix to a comment, a doc, a rule or a skill is not reviewed again. There is no third round.
4. Mark `(REVIEW)` done when no blocking finding is open, with the review's last line, what was dismissed and the issues filed. Mark it `(BLOCKED)` only when a blocking finding is still open after the second round, and say which. No issue is filed because a commit went unread.

Do not merge the PR unless the user asks.
