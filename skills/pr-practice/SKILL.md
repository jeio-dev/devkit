---
name: pr-practice
description: Writes a pull request's title and body - the smallest visual that shows the change, before-and-after evidence that it works, and a merge-danger call (one-way or two-way door, and blast radius). For a PR that builds a Devkit ticket, the evidence is the scenario-to-test table, and the body ends with the Closes lines and spec gaps that inspect, review-fix and close read. Loaded by Devkit's build; use whenever writing or updating a PR body.
---

# PR practice

Ported from Matt Pocock's `pr` skill (MIT), whose Summary visuals come from Dex Horthy's `show-me` skill (HumanLayer, MIT); see [NOTICE](../../NOTICE).

The calling skill gives you what was built: for a Devkit ticket, its id, its scenarios and the tests that cover them, and any spec gaps. Otherwise read the branch's diff against the default branch, and check whether it builds a Devkit ticket: if `.devkit/tracker.md` exists, follow its Work on a branch to find the issue that names this branch. That issue is a ticket, or a feature whose spec is one ticket; either counts as a Devkit ticket here, whatever the commit messages say. Then read its spec too, and find the spec gaps yourself: behaviour in the diff that no scenario covers.

Skip preambles and keep prose brief. Use the terms in `GLOSSARY.md` if it exists. When you give the body as text to paste, fence it with four backticks so its own code blocks survive, and never add invisible characters: they land in the PR.

## Title

A Devkit ticket's PR is titled after the ticket. Otherwise name the change in plain words. With squash merges the title and body become the commit message, so make them stand alone: no "see above", no links to the chat.

## Body

```markdown
## Summary

<diagram, diff-sketch or tree>

## Evidence

<before and after>

## Merge danger

**Door:** <one-way or two-way>

<optional: why>

**Blast radius:** <one word>

<optional: what the merge could affect>

<Devkit ticket only: the Closes lines, then ## Spec gaps if any>
```

### Summary

Pick the smallest view that makes the key point clear: pseudocode for logic, a call tree for control flow, a component tree for UI, a shallow file tree for a refactor, Mermaid for interaction or data flow, or a `diff` sketch of one of these when the shape already exists and the point is what changes. Examples of each: [visuals.md](visuals.md).

Put each visual next to the one line of text it supports. Keep only the calls, files, states and boundaries a reviewer needs. One visual is usual, a few is fine, and all of them is too many.

### Evidence

Show that the change works, before and after. A screenshot is best when the change is visual and the environment can take one. Otherwise use test or command output: the test that failed before the change and passes after it.

For a Devkit ticket, the evidence is the scenario-to-test table, one row per scenario the ticket owns:

| Scenario | Test file | Test title | Before | After |
| --- | --- | --- | --- | --- |

- Test title is the scenario's name, exactly.
- Before is why the test failed when it first ran (say "not seen" if you didn't see it run). After is its result in the full test run.
- A ticket that owns no scenarios says "Owns no scenarios", names the line in its body that says what to change, and gives the full test run before and after: the same tests passing, since behaviour didn't change.

### Merge danger

- **Door.** Two-way if a revert undoes it. One-way if it destroys data, migrates a schema, changes a published interface, or sends something that can't be unsent.
- **Blast radius.** One word for how far a bad merge reaches (a function, a page, every consumer), then the ramifications worth checking, such as layout shift, a consumer breaking, or a slower path.

### Devkit ticket

After Merge danger:

1. On GitHub, tracker's Link PR lines: `Closes #<n>` for the ticket, or for the feature when the spec is one ticket. Locally there are no issue numbers and Link PR is the ticket's `pr:` field, so leave this out.
2. A `## Spec gaps` section if there are any: behaviour no scenario covers, one line each. Leave it out when there are none.

Local mode has no PRs, so build writes no body there; write one only when asked.

## Updating a body

When work lands on a PR that already has a body (a `blocks-merge` follow-up built on its branch), read the body first and keep it. Add the follow-up's Link PR line, its rows in the Evidence table, and any change to Merge danger. Don't rewrite the rest.
