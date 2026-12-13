---
name: close
description: Ships an inspected Devkit PR or branch - merges it with the repo's merge method (locally, merges the branch and marks its tickets done), lists the tickets it unblocked, closes the feature when its tickets are done and the goal when this was its last feature, and picks the debrief level. Refuses to merge while a blocks-merge follow-up is open or the PR is a draft. Use when inspect has passed, or when the fix loop ended with only non-blocking follow-ups.
---

# Close

Load `tracker` for every tracker operation. If Devkit isn't set up, it stops and points to `/devkit-setup`.

Read `.devkit/config.yml` for `default_branch`, the tracker, and `github.merge_method`.

## 1. Find the work

Find the PR or branch the user names, else the current branch. Find its ticket and feature (tracker's Work on a branch), and the feature's Parent, which is its goal if it has one. Locally, Check out the branch first: inspect and review-fix recorded their comments and follow-ups there. If the working tree has uncommitted changes, stop and say so.

## 2. Stops

Check in order. A stop merges nothing and changes no status.

- **Not inspected.** Read the ticket's comments (tracker's Review records) and take the latest record. A pass, or `review-fix: filed follow-ups`, is a go. `inspect round <N>: findings` points to `/review-fix`. A `review-fix round` comment, or no record at all, points to `/inspect`.
- **An open `blocks-merge` follow-up.** Run Children of the feature and keep those open with the `blocks-merge` label whose `Found in:` line names this ticket (one with no such line counts). List them, say each must be fixed first, and stop. Non-blocking follow-ups never stop a merge.
- **A draft PR.** Say it is a draft, ask whether to make it ready, and on a yes use Ready. Otherwise stop.

## 3. Merge

Merge. On GitHub, then `git switch` to `default_branch` and `git pull --ff-only`. Locally, Merge switches to `default_branch` for you.

Close each ticket the branch builds that the merge didn't close: on GitHub, Read each and Close any still open; locally, Close each, which for a whole-spec feature is the feature itself. Locally, commit those files by path, "Close <ticket>".

Run Newly unblocked on each closed ticket, and list what it reports.

## 4. Feature, goal and debrief

- **Feature.** If every child of the feature that isn't a follow-up (`bug`, `spec-gap` or `unclear`) is done or dropped, Close the feature. List its open follow-ups as the backlog; they don't hold it open.
- **Goal.** If the feature has a goal, and every child of the goal is done or dropped and its goal doc has nothing under Not yet split (a bare `None.` is nothing), Close the goal.
- **Debrief.** Goal level if the goal closed, feature level if only the feature did, and none yet if the feature is still open: say what's next instead (the next ready ticket, `/build`). Point to `/debrief` and name the level.

Report what merged, closed and unblocked. If the fix loop filed follow-ups, say how many and their labels: each is a debrief signal.
