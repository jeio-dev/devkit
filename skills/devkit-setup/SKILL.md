---
name: devkit-setup
description: Sets up a repo for Devkit by choosing where work is tracked, local Markdown files or GitHub Issues, and writing .devkit/config.yml, which every other Devkit skill reads. Run once per repo before the other Devkit skills, or again to switch trackers.
disable-model-invocation: true
---

# Devkit setup

Choose the tracker, check that it works, and write `.devkit/config.yml`. Write nothing until the user has confirmed the choice and every check for it has passed.

## 1. Look

- `.devkit/config.yml`: if it exists, this is a re-run. Show its contents and ask whether to keep it or switch. Keeping it ends the skill. When switching, say that existing tickets stay where they are: setup does not move tickets between trackers.
- `git remote -v`: note whether any remote points at github.com.

## 2. Propose

Recommend one tracker and let the user accept it in a word:

- **GitHub Issues** when a remote points at github.com.
- **Local files** otherwise: tickets are Markdown files in `.devkit/tickets/`.

Ask nothing else. Labels, folders and file formats are fixed.

## 3. Check (GitHub only)

Run each check in order. If one fails, stop, report the failure and how to fix it, and write nothing.

1. `gh --version` reports 2.94 or later. Devkit needs gh's native `--parent` and `--blocked-by` flags; older versions must upgrade gh.
2. `gh auth status` succeeds.
3. `gh repo view --json nameWithOwner,viewerPermission` resolves, and `viewerPermission` is `ADMIN`, `MAINTAIN` or `WRITE`. If the repo is a fork of someone else's, confirm with the user that issues belong in it and not upstream.

## 4. Write

Write `.devkit/config.yml` with exactly these fields:

```yaml
tracker: github        # or: local
github:
  repo: owner/name     # the nameWithOwner from step 3; omit the github block for local
```

Then:

- **Local:** create `.devkit/tickets/.gitkeep`.
- **GitHub:** create every label in the Labels table of [../tracker/github.md](../tracker/github.md) that the repo lacks. List existing labels with `gh label list --limit 200 --json name`, then run `gh label create <name> --description "<means>"` only for missing ones. Never edit or delete existing labels.

## 5. Report

Say what was written and created, and tell the user to commit `.devkit/`. Do not commit.
