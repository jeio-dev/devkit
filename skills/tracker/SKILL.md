---
name: tracker
description: Gives the commands for Devkit's tracker operations (create, set parent, block, next ready, status, label, link PR, close, drop) and its label list, for whichever tracker .devkit/config.yml names. Loaded by Devkit workflow skills whenever they read or write goals, features, decisions, tickets or follow-ups.
user-invocable: false
---

# Tracker

1. Read `.devkit/config.yml`. If it is missing, stop and tell the user to run `/devkit-setup`. Do not create it.
2. Load the file for its `tracker` value:
   - `local`: [local.md](local.md)
   - `github`: [github.md](github.md)
3. Use only the operations in that file. Workflow skills name operations, never backends.

## Issue kinds

Every issue has exactly one kind label:

| Kind | Parent | Filed by |
|---|---|---|
| `goal` | none | define-goal |
| `goal:decision` | its goal | define-goal |
| `feature` | its goal, or none | define-feature |
| `ticket` | its feature | make-tickets, review-fix |
| `idea` | none | any step: a backlog capture |

A review-fix follow-up is a `ticket` plus one of `bug`, `spec-gap` or `unclear`. The full label list, with meanings, is in [github.md](github.md); local tickets use the same names.

## Blocked by

A blocked-by link means the blocked issue cannot be built or tested until the blocker is done. Link only real prerequisites: an issue that merely comes later stays unlinked, so it can be picked in any order. A follow-up that must land before a PR merges uses the `blocks-merge` label instead, not a link.

## Manual steps

An issue with steps only the user can do (create an account, an API key or a secret, click through a dashboard, check something by hand) gets the `manual` label, and its body lists those steps under `## Manual steps`. Decision issues don't get it: `goal:decision` already means the user decides.
