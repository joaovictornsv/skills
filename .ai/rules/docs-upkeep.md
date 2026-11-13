# Docs upkeep

These instructions are only useful while they are true. When work proves one wrong, fix it in the same change.

Fix when:

- A documented command, path, env var or setup step fails because the doc is stale.
- A rule or skill caused, or would cause, the same mistake twice.
- A task revealed a sharp edge or workflow the next agent needs.

Skip one-off noise, outages, guesses you could not verify, and anything sensitive (secrets, customer data, personal details).

How:

1. Verify the mismatch against the real command output or code. Not from memory.
2. Edit the one place that owns the fact. Link to it instead of copying it.
3. Project facts go in `.ai/project.md`. Shared rules and skills (`.ai/rules/`, `.ai/skills/`) come from the central skills repo and are overwritten on update: fix them there, not here.
4. Say in the reply or PR body what you changed in the docs.
