# Models and effort

Run each piece of work on a model strong enough for it, and no stronger.

## Before you start

Check the model **and** the effort you are running at against the issue's **Models and Effort** section. If either differs from what it lists for the step you are about to do, stronger or weaker, stop and ask the user to switch (`/model`, `/effort`) before writing any code. If you cannot tell your effort, ask the user to confirm it first.

Only the user switches. Do not hand the main work to a subagent on another model or effort to get around this: it starts with only your brief and cannot stop to ask the user. Subagents stay for support work such as reviews.

## Picking a model

Pick per step. Split work into steps only when they need different models.

| The step | Model · effort |
| --- | --- |
| The exact change is known: values, files, small edits | Sonnet · medium |
| A bigger code change with a clear plan | Sonnet · high |
| Needs judgment: visual taste, a new structure, a refactor other work depends on, a performance budget | Opus · high |
| Open-ended: a new area or look where a wrong start is costly | The strongest model (Fable) · high for the plan; Opus · high to build it once the user approves |
| Only a person can do it: listen, play, decide | The user |

Use the current version of each model. Examples in `.ai/project.md` win over this table.

## Habits

- Start at the listed effort. If the result is weak, raise the effort one level first; change the model only if that is not enough.
- Support work does not need the main model: checks, PR text and reviews of small diffs are fine on Sonnet · medium.
- No `xhigh` or `max` unless the issue says so.
