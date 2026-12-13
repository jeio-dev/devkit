---
name: tracker
description: Gives the commands for Devkit's tracker operations (create, read and write goal, intent and spec docs, set and read parent, children, block, next ready, list open, list in progress, status, label, link PR, close, drop) by reading the repo's .devkit/tracker.md, plus Devkit's issue kinds and labels. Loaded by Devkit workflow skills whenever they read or write goals, features, decisions, tickets, specs or follow-ups.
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
| `ticket` | its feature | make-tickets, review-fix |
| `idea` | none | any step: a backlog capture |

A review-fix follow-up is a `ticket` plus one of `bug`, `spec-gap` or `unclear`.

## Docs

A goal has one doc, `goal`. A feature has two, `intent` and then `spec`. Read and write them only with the Read doc and Write doc operations, so each doc has one home.

## Blocked by

A blocked-by link means the blocked issue cannot be built or tested until the blocker is done. Link only real prerequisites: an issue that merely comes later stays unlinked, so it can be picked in any order. A follow-up that must land before a PR merges uses the `blocks-merge` label instead, not a link.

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
| `spec-gap` | Follow-up: the spec misses a case or contradicts itself; re-enters at make-spec |
| `unclear` | Follow-up: nobody can say what correct is yet; re-enters at define-feature |
| `in-progress` | Being built |
| `blocks-merge` | A follow-up that keeps its PR in draft until fixed |
| `manual` | Has steps only the user can do, listed under Manual steps |
