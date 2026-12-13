---
name: make-tickets
description: Splits a feature's spec (spec.md) into ordered tickets filed under the feature, each owning named scenarios, with blocked-by links only for real prerequisites and the manual label for steps only the user can do. Shows the split and files it after one approval. Use when the user wants to split, break down or ticket a spec, or when spec-out calls it for a spec that holds more than one ticket of work.
---

# Make tickets

Load `tracker` for every tracker operation. If Devkit isn't set up, it stops and points to `/devkit-setup`.

Nothing is filed before the user approves at step 3.

## 1. Start

- **Find the feature.** The user names it, or it is the only open one with a spec. If it is ambiguous, list the candidates and ask.
- **Read doc** `spec`. If the feature has none, stop and point to `/make-spec`; ask nothing and file nothing.
- **Read doc** `intent`, for its Manual steps.
- Run Children of the feature and read each work ticket's "Owns these scenarios" list (tracker says what a work ticket is). A scenario is **unowned** when no open or done work ticket lists it and, if the feature was already built whole (it has a branch: a `pr:` locally, a merged PR on GitHub), no test is titled exactly after it. Split only the unowned ones. If none is unowned, say so and file nothing; if the user named a `spec-gap` follow-up, Close it, with a comment saying the revision needed no new ticket.

## 2. Split

A **ticket of work** (tracker defines it) is a slice that can be built, tested and merged on its own, as one PR a reviewer can take in at once. If the unowned scenarios are one ticket of work: when the feature has no work tickets, was never built, and no `spec-gap` follow-up was named, say the whole spec is one ticket, file nothing, and point to `/build`, which takes it as it is; otherwise file them as one new ticket. If they are more than one ticket of work, split them as below.

- **Owns.** Each ticket owns scenarios by their exact names in the spec, and every unowned scenario goes to exactly one ticket. Group by the spec's Rules. A slice runs through the test seam; never split by layer.
- **Order.** The lowest number is built first, so put a ticket's prerequisites before it.
- **Blocked by.** Only when a ticket cannot be built or tested without another's code. A ticket that merely comes later stays unlinked, so it can be picked in any order.
- **Manual.** Steps only the user can do (intent.md's Manual steps, or anything else the spec needs, such as an account or a secret) go in their own ticket, labelled `manual`, with the steps under `## Manual steps`. It owns no scenarios. Block another ticket on it only if that ticket cannot be built or tested without it.
- **Constraints.** A spec Constraint goes in the body of the ticket whose scenarios check it.
- **Titles and bodies.** A title says the outcome in glossary terms. The body is "Owns these scenarios from the spec:" and the names, plus any constraint. Copy no scenario text: the spec is its one home.

## 3. Approve

Show in one message a table of the tickets in order: number, title, owned scenarios, blocked by (with the reason), `manual` or not. Ask for one approval. If the user asks for any edit, make it and show the whole table again; an edit with "go ahead" still gets shown again.

## 4. File

On an explicit yes, in order, so each blocker exists first:

1. Create each ticket, kind `ticket`, under the feature.
2. Block, where the table says so.
3. Label `manual`, where it says so.
4. If the user named a `spec-gap` follow-up, Close it, with a comment naming the new tickets. If it had `blocks-merge`, give each new ticket `blocks-merge` and start its body with the follow-up's `Found in:` line, so the PR it holds back stays held.

Start nothing. Report each ticket's id, and say `/build` takes the next ready one.
