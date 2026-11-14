---
name: review-pr
description: Review a pull request, a branch or the current uncommitted diff against its context. Find real issues, gaps, pattern drift and code that could be smaller, check security and performance, say which findings block, and end with whether it is ready to merge. Use when asked to review a PR or "check my changes".
---

# review-pr

Review. Do not change code unless the user asks.

**Target:** a PR URL or number, a branch, or nothing. Nothing means the PR for the current branch, or the current diff (`git diff <base branch>...HEAD` plus uncommitted changes) when there is no PR.

## 1. Context first

Read everything attached before judging the diff: the PR description, linked issues, review comments, and any link they reference (`gh pr view`, `gh pr diff`, `gh issue view`). If a link cannot be read, say so. Do not invent the expected behavior.

State in one or two sentences what the change is expected to do. That is the bar.

## 2. Read the whole diff

Not a sample. If it is too large to read completely, say what you skipped and do not claim it is ready.

Report only findings, grouped as in `.ai/rules/no-broken-windows.md`: **Issue**, **Gap**, **Pattern drift**, **Lean**. Skip style taste, naming preferences, hypothetical bugs with no realistic path, and suggestions outside the change's purpose. It is pattern drift only when the codebase already has a clear pattern the change should have followed.

**Effort:** match it to the diff. Run what it takes to check that the change does what was expected; do not go on to probe how far a claim holds. A change to docs or comments only is read against the code, and that is the review.

**Lean:** dead or speculative code, a helper that already exists (name the path), what the stdlib or an installed dependency already does, an abstraction with one use, near-copies. Report it only with the shorter version and about how many lines it saves. Never suggest cutting what `.ai/rules/lean-code.md` says never to cut.

**Security and performance:** untrusted input reaching queries, shell, HTML or file paths; missing auth or permission checks; secrets in code or logs; queries in loops, unbounded reads, missing indexes or pagination on growing data.

## 3. Follow it past the diff

Read the code outside the diff that the change depends on: callers, shared helpers, config. Think of production data volume, the first run after deploy, concurrent use and failure paths. A problem the change triggers is in scope; if its fix belongs elsewhere, report it as a **Gap** to track separately.

## 4. Merge state

For a PR, check it merges cleanly and its required checks pass on the current head. A conflict or a failing check is an **Issue**.

## Re-reviews

Check the earlier findings, the new commits and the merge state on the new head, not the whole change from zero. Judge earlier findings against the original risk, not the smallest fix you suggested. In code unchanged since the last round, report a new finding only when it is blocking.

## Output

Each finding: file and line, what is wrong, and what it costs if it stays: who meets it, how often, with what result. No such sentence, no finding.

Mark each Issue, Gap and Pattern drift **blocking** or **not blocking**. Blocking: a user would meet it (a wrong result, lost data, a security hole, a failing required check), or the change does not do what was expected. Anything else is not blocking: true and worth a fix, but nobody would meet it.

Each Lean finding shows the shorter version. With Lean findings, add `Lean: -<N> lines possible.` Nothing found: say so.

Every risk you mention is a finding or dismissed in one line. Dismiss in writing only what the author is likely to worry about. When you suggest several fixes, say which one is required.

End with exactly one line:

`Ready to merge: yes` or `Ready to merge: no`

`yes` when the change does what was expected and no finding is blocking. Findings that are not blocking are listed and do not change the line. Lean findings do not block either, unless the extra code is a new dependency or a duplicate of a helper that must change with it.
