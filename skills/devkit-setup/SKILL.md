---
name: devkit-setup
description: Installs Devkit in a repo. Chooses where work is tracked, local Markdown files or GitHub Issues, checks or sets up everything the other Devkit skills need (test and typecheck commands, default branch, merge method, instructions file, permissions), and writes .devkit/config.yml and .devkit/tracker.md. Run once per repo before the other Devkit skills, again to switch trackers, or again after a Devkit update.
disable-model-invocation: true
---

# Devkit setup

An installer: once it finishes, no Devkit skill should stop on a missing prerequisite. Look, propose everything in one message, check, then write. Write nothing until the user has confirmed the proposal and every check has passed.

## 1. Look

Gather these without asking:

- **Existing install.** If `.devkit/config.yml` exists, this is a re-run. Show its contents and ask whether to keep the tracker or switch. Either way, carry on through every step below: a re-run fills in whatever is missing or outdated. When switching, say that existing tickets stay where they are: setup does not move them between trackers.
- **Remote.** `git remote -v`: does any remote point at github.com?
- **Test command.** Find it in the project's own files: `package.json` scripts (use the package manager its lockfile names), `Makefile`, `pyproject.toml`, `Cargo.toml`, `go.mod` and the like. npm's placeholder `echo "Error: no test specified" && exit 1` counts as none. If there is none, stop and say so: build and review-fix work test-first and cannot run without one. The user can add a test runner, or give the command, and re-run.
- **Typecheck command.** Optional. Find it the same way: a `typecheck` or `type-check` script in `package.json` (run with the lockfile's package manager); otherwise `tsc --noEmit` when there is a `tsconfig.json`, or `mypy` or `pyright` when `pyproject.toml` configures it. None is fine: carry on without one.
- **Install command.** The one the same lockfile implies (`npm ci` for `package-lock.json`), if there is one. build runs it when tests fail for missing dependencies.
- **Default branch.** With a remote, `git symbolic-ref --short refs/remotes/origin/HEAD` (drop the `origin/`); otherwise `git branch --show-current`. For GitHub, step 3 reads it from GitHub instead.
- **Instructions file.** Which of `CLAUDE.md`, `AGENTS.md` and `CLAUDE.local.md` exist at the repo root.
- **Drafts ignored.** Whether `.gitignore` at the repo root already lists `.devkit/drafts/`.

## 2. Propose

Send one message the user can accept in a word, or correct line by line:

- **Tracker.** GitHub Issues when a remote points at github.com; otherwise local files under `.devkit/`.
- **Test command**, as found.
- **Typecheck command**, as found, or "none".
- **Default branch**, as found.
- **Merge method** (GitHub only): the first of squash, merge and rebase that the repo allows, read in step 3.
- **Instructions file**, which gets the Devkit block:
  - `CLAUDE.md` exists: use it, unless all it holds is an `@AGENTS.md` import; then use `AGENTS.md`.
  - Only `AGENTS.md` exists: use it. Claude Code reads `AGENTS.md` when there is no `CLAUDE.md`. If `CLAUDE.local.md` exists, say that it stops Claude Code from reading `AGENTS.md`, and propose adding an `@AGENTS.md` line to it.
  - Neither exists: ask which to create; don't pick for them.
- **Drafts folder**: add `.devkit/drafts/` to `.gitignore` (creating it if missing), so interview drafts stay out of commits. Say if it's already there.
- **Permission allowlist**, recommended: add these rules to `.claude/settings.json` so Devkit skills don't stop for prompts mid-run. List them in the message.
  - Always: `Bash(git status:*)`, `Bash(git diff:*)`, `Bash(git log:*)`, `Bash(git switch:*)`, `Bash(git add:*)`, `Bash(git commit:*)`, `Bash(<test command>:*)`, `Bash(<typecheck command>:*)` if there is one, and `Bash(<install command>:*)` if there is one.
  - Local: also `Bash(git merge:*)`, which close uses to merge a branch.
  - GitHub: also `Bash(git push:*)`, `Bash(git pull:*)`, `Bash(gh issue:*)`, `Bash(gh pr:*)`, `Bash(gh api:*)`.

Ask nothing else. Labels, folders and file formats are fixed.

## 3. Check (GitHub only)

Run each check in order. If one fails, stop, report the failure and how to fix it, and write nothing.

1. `gh --version` reports 2.94 or later. Devkit needs gh's native `--parent` and `--blocked-by` flags; older versions must upgrade gh.
2. `gh auth status` succeeds.
3. `gh repo view --json nameWithOwner,viewerPermission,isFork,defaultBranchRef,squashMergeAllowed,mergeCommitAllowed,rebaseMergeAllowed` resolves, and `viewerPermission` is `ADMIN`, `MAINTAIN` or `WRITE`. If `isFork` is true, confirm with the user that issues belong in the fork and not upstream. Take the default branch from `defaultBranchRef.name` and the merge method from the allowed flags. If either differs from the proposal, say so.

## 4. Write

1. **`.devkit/config.yml`**, exactly these fields:

   ```yaml
   tracker: github          # or: local
   instructions: CLAUDE.md  # or AGENTS.md: the file holding the Devkit block
   test: npm test
   typecheck: npm run typecheck  # omit when none
   default_branch: main
   github:                  # omit the github block for local
     repo: owner/name       # nameWithOwner from step 3
     merge_method: squash   # squash, merge or rebase
   ```

2. **`.devkit/tracker.md`**, copied from [../tracker/templates/github.md](../tracker/templates/github.md) or [../tracker/templates/local.md](../tracker/templates/local.md). For GitHub, replace every `OWNER/NAME` with the repo. The first line holds the template's version.
   - No copy yet, or the tracker was switched: write it.
   - The copy's version is older than the template's: show the diff between the copy and the new template, and replace it only if the user agrees. The repo may have edited its copy.
   - Same version: leave it alone.

3. **Labels** (GitHub only): create every label in the Labels table of [../tracker/SKILL.md](../tracker/SKILL.md) that the repo lacks. List existing labels with `gh label list --repo <repo> --limit 200 --json name`, then run `gh label create <name> --repo <repo> --description "<means>"` only for missing ones. Never edit or delete existing labels.

4. **Instructions file.** Create the file, or add the `@AGENTS.md` line, if agreed in step 2. Then write this block in the chosen file, filling in the tracker:

   ```markdown
   ## Devkit

   Work is tracked in <GitHub Issues on owner/name | local files under `.devkit/`>. For any goal, feature, ticket or spec work, load the `tracker` skill. Devkit settings are in `.devkit/config.yml`.
   ```

   If a `## Devkit` section already exists, replace it, up to the next `## ` heading, rather than adding a second one. Change nothing else in the file.

5. **`.gitignore`**: add a `.devkit/drafts/` line, creating the file if needed. Skip it if the line is already there.

6. **Allowlist**, if accepted: add the rules to `permissions.allow` in `.claude/settings.json`, creating the file if needed. Keep every existing setting and rule, and skip rules already there.

## 5. Report

Say what was written and created, including the `.gitignore` line, and tell the user to commit `.devkit/`, `.gitignore`, the instructions file and `.claude/settings.json`. Do not commit.
