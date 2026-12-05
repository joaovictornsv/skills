---
name: create-issue
description: Create or update a GitHub issue from a feature request, a bug, a vague idea or a finding. The issue is written for the developer who implements it - it names the files to change, the code to reuse, and the model and effort to build it with. Use when the user asks to create, file, scope or update an issue.
---

# create-issue

The reader is the developer who implements it. Do the codebase reading here, once, so `implement-issue` starts from the map instead of scouting again.

## Before creating

1. Search for duplicates: `gh issue list --state all --search "<keywords>"`.
2. Map the change: the files to change (`path:line` where it helps), the closest existing code to copy, helpers to reuse, and the tests to add. Every path you write must be one you opened.
3. Labels: only ones `gh label list` returns. Never create one.

## Body

Title: short and specific. Body:

```markdown
## Context

<the problem or the gap, one paragraph>

## Scope

<what lands, as bullets>

## Acceptance criteria

<what must be true when it is done>

## Where to change

- `<path>`: <what changes there>
- Reuse: `<helper or pattern>` in `<path>`
- Tests: `<test file to extend or create>`
```

End the body with the Models and Effort section below, filled in.

**Bug:** replace Context and Scope with **What happens**, **Expected** and **Steps to reproduce**. Where to change names the fault, or the suspects you narrowed it to.

**Vague feature** (the user describes a need, not a task): first ask what you need to know about who it is for and why. Then write Context as the problem and who feels it, Scope as **Must have** and **Out of scope**, and Acceptance criteria as `Given <context>, when <action>, then <result>` lines. Write it in the user's terms, not implementation terms.

**Finding** from other work (`.ai/rules/no-broken-windows.md`): open with `Found while working on #N. Group: **<group>**.`, put the evidence in it, and keep it as small as the fix.

**Sub-issue** (one piece of a parent issue that lands on its own): title `part of #<parent> - <title>`, e.g. `part of #42 - Reset link on the login page`. The title says what this piece does; the parent number is the only link.

## Models and Effort

Every issue ends with this section, so the agent that implements it runs on a model strong enough for the work and no stronger. Pick per step; split the issue's work into steps only when they need different models.

| The step | Model · effort |
| --- | --- |
| The issue names the exact change: values, files, small edits | Sonnet · medium |
| A bigger code change with a clear plan | Sonnet · high |
| Needs judgment: visual taste, a new structure, a refactor other work depends on, a performance budget | Opus · high |
| Open-ended: a new area or look where a wrong start is costly | The strongest model (Fable) · high for the plan; Opus · high to build it once the user approves |
| Only a person can do it: listen, play, decide | The user |

Use the current version of each model. Effort is the first lever: `xhigh` only where the work is large and new, never `max`. Examples in `.ai/project.md` win over this table.

```markdown
## Models and Effort

**Before you start:** check which model you are running as. If it is not the one listed for the step you are about to do, stop and ask the user to switch (`/model`, and `/effort` for the effort) before writing any code. Do not carry on with a different model, stronger or weaker, without the user's OK.

| Step | Model | Effort |
|---|---|---|
| <step, or "All of it"> | <model> | <effort> |

Why: <one line>

**Habits**
- Start at the effort above. If the result is weak, raise the effort one level first; change the model only if that is not enough.
- Support work does not need the main model: checks, PR text and reviews of small diffs are fine on Sonnet · medium.
- Do not use `xhigh` or `max` unless this section says so.
```

## Create

```bash
gh issue create --title "TITLE" --label "<existing label>" \
  --assignee "$(gh api user --jq .login)" \
  --body "$(cat <<'EOF'
…
EOF
)"
```

Return the URL. Do not start implementing unless asked.

To update an issue, edit the body (`gh issue edit N --body-file <file>`). Comments are for conversation, not status.
