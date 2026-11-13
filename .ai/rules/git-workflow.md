# Git workflow

Applies to every git operation, whether or not a skill is driving it. The base branch is the one in `.ai/project.md` (default `main`).

## Never

- Force push (`--force`, `--force-with-lease`).
- Rebase or squash merge. Each commit is a unit of work; keep the chain.
- `git reset --hard`, or amend / reset a commit that is already pushed. Fix it with a new commit.
- Push to the base branch directly. Always go through a PR.
- Merge your own PR unless the user asks.
- Touch `.git/config` or the git identity.
- Commit secrets, tokens, credentials or `.env` files.

Amend and `git reset --soft HEAD~1` are fine only on commits not pushed yet. Update with `git pull --ff-only`. Merge with a regular merge commit.

If an operation feels destructive or history-rewriting, do not run it. Ask.

## Branches and PRs

1. Branch from the latest base branch: `feature/<issue>-<short-slug>`.
2. Push with `git push -u origin HEAD`.
3. Open the PR with the `create-pr` skill. `Closes #<N>` closes the issue on merge.

## Commits

Commit only when the user asks. Running `implement-issue` is that request for its issue. Do not gate a commit on tests or lint; checks belong to the PR.

Stage files by name (`git add <file>`, not `git add .`). One logical change per commit.

Every commit is tied to an issue. If none exists, create one first (`create-issue`).

```text
#42 Add the reset link to the login page

- optional bullets with details
```

- **Subject:** `#<issue number> <title>`. The title says what this commit does; it does not have to match the issue title.
- **Body (optional):** `- ` bullets with details the subject does not cover.
- **No type prefixes** (`feat:`, `fix:`, `chore:`). The issue number is what matters.
- Pass multi-line messages with a HEREDOC: `git commit -m "$(cat <<'EOF' ... EOF)"`.
