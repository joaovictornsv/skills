#!/usr/bin/env bash
# Install or update the shared rules and skills in a project.
#   install.sh [--link-claude] [project dir, default: current dir]
# Copies .ai/INDEX.md, .ai/rules and .ai/skills (overwriting the shared files),
# creates .ai/project.md only if missing, and points CLAUDE.md and AGENTS.md at .ai/INDEX.md.
# --link-claude also links .claude/skills -> ../.ai/skills so the skills work as /slash commands.
set -euo pipefail

src="$(cd "$(dirname "$0")" && pwd)/.ai"
link=0
[ "${1:-}" = --link-claude ] && { link=1; shift; }
dest="$(cd "${1:-.}" && pwd)"
[ "$dest" = "$(dirname "$src")" ] && { echo "Run it on a project, not on the skills repo." >&2; exit 1; }

mkdir -p "$dest/.ai"
cp "$src/INDEX.md" "$dest/.ai/"
cp -R "$src/rules" "$src/skills" "$dest/.ai/"
[ -f "$dest/.ai/project.md" ] || cp "$src/project.md" "$dest/.ai/"

point() { # file line
  if [ ! -f "$dest/$1" ]; then printf '%s\n' "$2" >"$dest/$1"
  elif ! grep -qF '.ai/INDEX.md' "$dest/$1"; then printf '\n%s\n' "$2" >>"$dest/$1"; fi
}
point CLAUDE.md '@.ai/INDEX.md'
point AGENTS.md 'Read `.ai/INDEX.md` and follow it.'

if [ "$link" = 1 ]; then
  if [ -e "$dest/.claude/skills" ] && [ ! -L "$dest/.claude/skills" ]; then
    echo "Skipped link: .claude/skills already exists and is not a link." >&2
  else
    mkdir -p "$dest/.claude" && ln -sfn ../.ai/skills "$dest/.claude/skills"
  fi
fi

echo "Installed in $dest/.ai. Fill in .ai/project.md if you have not yet."
