---
name: define-feature
description: Defines one feature that fits one session, on its own or as one feature of a goal - reads back the request, checks its size, interviews the user, and after one approval files the feature issue with its intent doc (intent.md). Hands off to define-goal when the work won't fit one session, and re-enters on an `unclear` follow-up ticket. Use when the user wants to define, scope or pin down a feature before building it.
---

# Define feature

Load `tracker` for every tracker operation. If Devkit isn't set up, it stops and points to `/devkit-setup`.

Nothing goes into the repo or the tracker before the user approves at step 5. The only file written earlier is the draft.

## Drafts

The draft is `.devkit/drafts/<feature-slug>.md`, in both tracker modes (setup gitignores the folder). It lets the user stop at any point and pick up later without losing an answer:

```markdown
# Draft: <feature-slug>

Goal: <goal id, or none>

## Read-back

<the confirmed read-back>

## Decisions

- <one line each>

## Assumptions

## Terms

## Open questions
```

Checkpoint after the read-back is confirmed and after every answered round. Make small edits (add or change lines); never re-read the draft during the session.

## 1. Start

- **An `unclear` follow-up ticket**: go to **Re-entry on an `unclear` follow-up** below.
- **A feature draft exists** in `.devkit/drafts/` for this feature: offer to resume (or resume, if the user already asked). On resume, read only the draft, skip to step 4, and ask the next frontier: its open questions and whatever its decisions unblock. Don't replay the conversation or re-ask anything it settles. If several feature drafts exist and the request doesn't say which, list them and ask.
- **A feature of a goal**: define-goal already filed its issue with a stub intent. Read doc the goal, and take this feature's line and the open questions define-goal passed down for it. Those questions join the first round. If Open blockers lists a decision ticket, name it and ask whether to go on without its answer.

## 2. Read back

Load `read-back` and loop until the user says an explicit yes.

## 3. Size check

From the agreed read-back, list the user-visible outcomes.

- **One outcome** (or several that only ship together): say so in a line, write the first checkpoint, and go to step 4.
- **Several outcomes that could each ship on their own**: list them, say the work won't fit one session, and propose handing off to define-goal. Write `.devkit/drafts/<goal-slug>.md`:

  ```markdown
  # Goal draft: <goal-slug>

  ## Read-back

  <the confirmed read-back>

  ## Outcomes

  - <one line each>
  ```

  Then stop and tell the user to run define-goal, which resumes from that draft. File nothing in the tracker.

After the first checkpoint, say once that the user can `/clear` or close the session at any time, and re-running define-feature resumes from the draft.

## 4. Interview

Load `interview-practice` and `ddd-practice`; ddd-practice's questions share interview-practice's rounds. Checkpoint after every answered round: one line per decision, assumption, term and open question.

## 5. Approve and file

When interview-practice ends with its four lists and Open questions is empty, show in one message:

- the full intent.md, built from [intent-template.md](intent-template.md), its sections in the template's order: Goal, Outcomes, Scope, Context, Decisions, Rules, Constraints, Terms, Assumptions, Manual steps, Done when;
- ddd-practice's proposed `GLOSSARY.md` and ADR changes, in full. Every entry in Terms links to a glossary entry, so each settled term that the glossary lacks is a proposed addition; with no `GLOSSARY.md` yet, propose the new file.

Ask for one approval. Only a yes to this message counts: "we're aligned", "wrap up" or "file it" said before the user has seen it is not approval. If the user asks for any edit, make it and show the whole thing again; an edit with "go ahead" still gets shown again. If open questions remain, keep interviewing: intent.md is never written with open questions.

On an explicit yes:

1. Write the glossary and ADR changes.
2. Create the feature issue, kind `feature`, titled after the feature, under its goal (as parent) if it has one. A feature define-goal already filed has its issue: skip this.
3. Write doc `intent` with the approved intent.md, replacing any stub.
4. If intent.md has Manual steps, Label the issue `manual`.
5. Delete the draft.
6. Report the issue and every file written.

## Re-entry on an `unclear` follow-up

An `unclear` follow-up means nobody can say what correct is for one point of a filed feature.

1. Read the follow-up ticket, and Read doc `intent` of its feature.
2. Find what the code does at that point today: run the test or one command that exercises it, or read the code when nothing runs it yet. Add no files to the repo. If intent.md already says what is right and the code breaks it, this is a `bug`, not `unclear`: say so, propose relabelling it for `/build`, and stop.
3. Read back only the unclear point, with `read-back`: what should be true, why it's unclear now, and in one line what the code does today. Loop until an explicit yes.
4. Interview only that point and what it affects, with `interview-practice` and `ddd-practice`. Don't re-ask what intent.md settles. Checkpoint to the feature's draft as usual.
5. Show the whole updated intent.md and any glossary or ADR changes for one approval, as in **5. Approve and file**.
6. On a yes: write the glossary and ADR changes, Write doc `intent`, and delete the draft.
7. If the follow-up has `blocks-merge`, first Create a `spec-gap` follow-up under the feature, titled after the point, whose body starts with the same `Found in:` line and says what intent.md now settles and names the command or code from step 2; give it `blocks-merge` too, so the PR stays held until the code matches. Then Close the `unclear` follow-up, saying how it was settled and naming any follow-up that replaced it.
8. If the change reaches Rules, Scope or Done when, point to `/spec-out` (with the new follow-up, if there is one), so the spec and the code catch up. Otherwise say nothing else is needed.
