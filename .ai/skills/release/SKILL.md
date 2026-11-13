---
name: release
description: Cut a release - collect what merged since the last release, propose the version and release notes, and after approval tag it and publish a GitHub release. Use when asked to release, tag a version, ship, or write release notes or a changelog.
---

# release

Tagging and publishing are visible to everyone: nothing is tagged, pushed or published before the user approves the version and the notes.

## 1. Gather

```bash
git fetch --tags origin
last=$(git describe --tags --abbrev=0 origin/<base branch> 2>/dev/null)   # empty on the first release
git log --merges --first-parent --format='%h %s' ${last:+$last..}origin/<base branch>
gh pr list --state merged --base <base branch> --search "merged:>=<date of $last>" --json number,title,labels,url
```

Stop if there is nothing new, the base branch's checks are failing, or a PR the user expects is not merged yet.

## 2. Propose

- **Version:** use the scheme in `.ai/project.md`. Semver by default: major for breaking changes, minor for features, patch for fixes only.
- **Notes:** group by what users notice (**New**, **Improved**, **Fixed**, **Breaking**), one line per change in user terms, each with its PR number. Leave out internal-only changes unless the project wants them.

Show the version and the notes. Wait for approval.

## 3. Publish

1. Create the release issue with `create-issue`: title `Release v<version>`, the approved notes as its body. Release commits and PRs reference it.
2. Run the release steps in `.ai/project.md` (version bump, build, changelog file). A version bump is a commit that follows `.ai/rules/git-workflow.md` and goes through a PR.
3. Tag and publish:

```bash
gh release create v<version> --target <base branch> --title "v<version>" --notes-file <notes file>
```

4. Run the deploy step from `.ai/project.md` if there is one, then check the released version is live.
5. Close the release issue with the release URL: `gh issue close <N> --comment "<release URL>"`. Return the release URL.
