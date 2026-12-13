---
name: close
description: Ships an inspected Devkit PR or branch - merges it with the repo's merge method (locally, merges the branch and marks its tickets done), lists the tickets it unblocked, closes the feature when its tickets are done and the goal when this was its last feature, and picks the debrief level. Refuses to merge while a blocks-merge follow-up is open or the PR is a draft. Use when inspect has passed, or when the fix loop ended with only non-blocking follow-ups.
disable-model-invocation: true
---

# Close

Load `tracker` for every tracker operation. If Devkit isn't set up, it stops and points to `/devkit-setup`.

Read `.devkit/config.yml` for `default_branch`, the tracker, and `github.merge_method`.

## 1. Find the work

Find the PR or branch the user names, else the current branch. Locally, if that is `default_branch`, run List in progress and take the only issue with a `pr:`; if there are several, list them and ask. Find its ticket and feature (tracker's Work on a branch), and the feature's Parent, which is its goal if it has one. Locally, Check out the branch first: inspect and review-fix recorded their comments and follow-ups there. If the working tree has uncommitted changes, stop and say so.

## 2. Stops

Check in order. A stop merges nothing and changes no status.

- **Not inspected.** Read the ticket's comments (tracker's Review records) and take the latest record. A pass, or `review-fix: filed follow-ups`, is a go. `inspect round <N>: findings` points to `/review-fix`. A `review-fix round` comment, or no record at all, points to `/inspect`.
- **An open `blocks-merge` follow-up.** Run Children of the feature and keep those open with the `blocks-merge` label whose `Found in:` line names this ticket (one with no such line counts). Drop any this branch builds (tracker's Work on a branch) when the ticket's latest record is an inspect pass: the merge closes it. If the latest record is still `review-fix: filed follow-ups` and the branch builds one, its fix is uninspected: point to `/inspect`, and stop. List the rest, say each must be fixed first, and stop. Non-blocking follow-ups never stop a merge.
- **A draft PR.** Say it is a draft, ask whether to make it ready, and on a yes use Ready. Otherwise stop.

## 3. Merge

Merge. On GitHub, then `git switch` to `default_branch` and `git pull --ff-only`. Locally, Merge switches to `default_branch` for you.

Close each issue the branch builds (the ticket and any `Found in:` issues built on it) that the merge didn't close: on GitHub, Read each and Close any still open; locally, Close each, which for a whole-spec feature is the feature itself. Locally, commit those files by path, "Close <ticket>".

Run Newly unblocked on each closed ticket, and list what it reports.

## 4. Feature, goal and debrief

- **Feature.** If every work ticket of the feature (tracker says what they are) is done or dropped, Close the feature. List its open follow-ups as the backlog; they don't hold it open.
- **Goal.** If the feature has a goal, and every child of the goal is done or dropped and its goal doc has nothing under Not yet split (a bare `None.` is nothing), Close the goal.
- Locally, commit the feature and goal files that changed by path, "Close <title>".
- **Debrief.** If the feature closed, point to `/debrief <feature id>` at feature level. If the goal closed too, say to run `/debrief <goal id>` at goal level after it, so the goal debrief can read this feature's record. If the feature is still open, there is no debrief yet: say what's next instead (the next ready ticket, `/build`).

Report what merged, closed and unblocked. If the fix loop filed follow-ups, say how many and their labels: each is a debrief signal.
