---
name: tracker
description: Gives the commands for Devkit's tracker operations (create, read and write goal, intent and spec docs, set and read parent, children, block, next ready, list open, list in progress, status, label, comment, link PR, find, check out, diff, draft, ready and merge a PR, close, drop) by reading the repo's .devkit/tracker.md, plus Devkit's issue kinds and labels. Loaded by Devkit workflow skills whenever they read or write goals, features, decisions, tickets, specs or follow-ups.
user-invocable: false
---

# Tracker

1. Read `.devkit/tracker.md`. If it or `.devkit/config.yml` is missing, stop and tell the user to run `/devkit-setup`. Do not create either.
2. Use only the operations in that file. Workflow skills name operations, never backends or paths.

`.devkit/tracker.md` is the repo's own copy of a template in [templates/](templates/), installed by devkit-setup. The repo may have edited it: follow the installed copy, not the template.

## Issue kinds

Every issue has exactly one kind label:

| Kind | Parent | Filed by |
|---|---|---|
| `goal` | none | define-goal |
| `goal:decision` | its goal | define-goal |
| `feature` | its goal, or none | define-feature |
| `ticket` | its feature | make-tickets, review-fix, define-feature (a follow-up it replaces) |
| `idea` | none | any step: a backlog capture |

A review-fix follow-up is a `ticket` plus one of `bug`, `spec-gap` or `unclear`. A **work ticket** is a `ticket` with none of those three: one that make-tickets filed. A follow-up owns the scenario its finding cites, if any.

A **ticket of work** is a slice that can be built, tested and merged on its own, as one PR a reviewer can take in at once.

## Docs

A goal has one doc, `goal`. A feature has two, `intent` and then `spec`. Read and write them only with the Read doc and Write doc operations, so each doc has one home.

## Blocked by

A blocked-by link means the blocked issue cannot be built or tested until the blocker is done. Link only real prerequisites: an issue that merely comes later stays unlinked, so it can be picked in any order. A follow-up that must land before a PR merges uses the `blocks-merge` label instead, not a link.

## Work on a branch

build records which issue a branch builds, so inspect, review-fix and close can find it again. On GitHub, it is the PR body's `Closes #<n>`; locally, it is the issue whose `pr:` holds the branch (List in progress, then Read each). That issue is the ticket, or the feature itself when the spec is one ticket. If several issues name the branch, the ticket is the one without a `Found in:` line; the others (follow-ups, or tickets filed for one) were built on it to unblock its merge and ride along, and merging the branch closes them too. Its feature is its Parent, or the issue itself when it is a feature.

## Review records

inspect and review-fix keep the fix loop's state as comments on that ticket (Comment), so a fresh session reads it back with Read. Locally a comment starts with the date; its first line after that is one of:

- `inspect round <N>: pass` or `inspect round <N>: findings`, then the numbered findings under `### Spec` and `### Standards`, and any notes under `### Notes`. A new comment's N is the number of inspect comments since the last `review-fix: filed follow-ups`, plus one.
- `review-fix round <N>: fixed <numbers>`, then what was not fixed or was filed as a follow-up, and why.
- `review-fix: filed follow-ups`, the round 3 record: each finding and the follow-up it became. It ends the count.

A follow-up's body starts with `Found in: <ticket id> (<PR or branch>)`, then the finding.

## Debrief records

debrief keeps its record as a comment (Comment) on the feature, or on the goal at goal level, so the goal debrief reads the feature records back with Read. The first line after the date is `debrief: feature` or `debrief: goal`, then one numbered line per lesson, or `No lessons.`:

`<n>. <the lesson>. Moment: <where it happened>. Route: <where it went, or none>. Status: <applied | not picked | recorded only>.`

## Manual steps

An issue with steps only the user can do (create an account, an API key or a secret, click through a dashboard, check something by hand) gets the `manual` label, and its body lists those steps under `## Manual steps`. Decision issues don't get it: `goal:decision` already means the user decides.

## Labels

Local issues use the same names in `labels:`. devkit-setup creates any of these a GitHub repo lacks, and never renames or deletes labels the repo already has.

| Label | Means |
|---|---|
| `goal` | Work over one session; parent of its features |
| `goal:decision` | A split-shaping question that needs its own session |
| `feature` | One session of work |
| `ticket` | Part of a feature, owning named scenarios |
| `idea` | A backlog capture, not yet defined |
| `bug` | Follow-up: the spec is right, the code is wrong; re-enters at build |
| `spec-gap` | Follow-up: the spec misses a case or contradicts itself; re-enters at spec-out |
| `unclear` | Follow-up: nobody can say what correct is yet; re-enters at define-feature |
| `in-progress` | Being built |
| `blocks-merge` | A follow-up that keeps its PR in draft until fixed |
| `manual` | Has steps only the user can do, listed under Manual steps |
