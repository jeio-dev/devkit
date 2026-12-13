---
name: define-goal
description: Defines work that won't fit one session as a goal - reads back the request, interviews the user and settles every question that would change the feature list before splitting, then after one approval files the goal doc (goal.md), a decision ticket for each question that needs its own session, and one feature per session of work, blocked by the decisions they depend on. Resumes from a define-feature goal draft, works one decision ticket per session, re-runs when a decision ticket is answered, and hands back to define-feature when there is only one session of work. Use when the user wants to define, scope or break down a big goal, or when define-feature hands off.
disable-model-invocation: true
---

# Define goal

Load `tracker` for every tracker operation. If Devkit isn't set up, it stops and points to `/devkit-setup`.

Nothing goes into the repo or the tracker before the user approves at step 5. The only file written earlier is the draft.

## Drafts

The draft is `.devkit/drafts/<goal-slug>.md`, in both tracker modes. define-feature leaves one with only Read-back and Outcomes when it hands off; add the other sections as the interview fills them:

```markdown
# Goal draft: <goal-slug>

## Read-back

<the confirmed read-back>

## Outcomes

- <one line each>

## Decisions

## Needs its own session

- <question>. Blocks: <outcomes>

## Passed down

- <outcome>: <a question that touches only it>

## Assumptions

## Terms

## Open questions
```

Checkpoint after the read-back is confirmed and after every answered round, with small edits and no re-reading, as define-feature does. After the first checkpoint, say once that the user can `/clear` at any time and re-running define-goal resumes.

## 1. Start

- **A decision ticket with no answer** in its comments, named: go to **Decide** below.
- **An existing goal**, or a decision ticket of one with an answer, named: go to **Re-run** below.
- **A goal draft exists**: offer to resume, or resume if the user already asked. Read only the draft, skip to step 3, and ask the next frontier. Don't replay it or re-ask what it settles. If several drafts exist, list them and ask.
- **Otherwise**, a new goal: step 2.

## 2. Read back

Load `read-back` and loop until the user says an explicit yes. Write the first checkpoint, with the outcomes you can see in it.

## 3. Interview

Load `interview-practice` and `ddd-practice`; ddd-practice's questions share the rounds. Sort every question before asking it:

- **Split-shaping**: its answer would change the feature list or touches more than one feature (can a user belong to several organizations?). Ask these first, and show no feature list until each is settled or sorted below.
- **Needs its own session**: split-shaping, but the user can't answer it now or it needs something outside this conversation (a talk with someone, a long study). Record it under Needs its own session with what it blocks, close its branch, and carry on with the questions that don't depend on it. Experiments you can run now are yours, not tickets.
- **Local**: touches one outcome only. Don't ask it. Record it under Passed down for define-feature.

The interview ends as interview-practice says, with split-shaping questions all settled or ticketed. Its Open questions list stays empty: what needs its own session is a pending decision.

## 4. Split

Split the outcomes into features: each is a slice that can ship on its own and fits one session. Only the features you can see: a part that depends on a pending decision, or that nobody can shape yet, goes under Not yet split with what it waits on, never a guess.

- **One session of work in all** (one feature, nothing split off): say so in a line and **hand back** (below).
- **Blocked by.** A feature is blocked by a decision ticket, or by another feature, only when it can't be defined or built without it. One that merely comes later stays unlinked.

## 5. Approve and file

Show in one message:

- the full goal.md, built from [goal-template.md](goal-template.md), with features and decisions named by title;
- each decision ticket: the question, why it needs its own session, and what it blocks;
- ddd-practice's proposed `GLOSSARY.md` and ADR changes, in full.

Ask for one approval. If the user asks for any edit, make it and show the whole thing again; an edit with "go ahead" still gets shown again. If open questions remain, keep interviewing.

On an explicit yes, in order, so each blocker exists first:

1. Write the glossary and ADR changes.
2. Create the goal issue, kind `goal`.
3. Create each decision ticket, kind `goal:decision`, under the goal. Its body is the question, why it needs its own session, what it blocks, and "Run `/define-goal <this ticket>` to work it, or comment the answer here and run `/define-goal`; either records it under Decisions in the goal doc and closes this ticket."
4. Create each feature, kind `feature`, under the goal, then Write doc `intent` with a stub: "Not defined yet: run define-feature", its one-line scope, and its Passed down questions. Block each feature on the decisions and features the plan names.
5. Write doc `goal` with the approved goal.md, now with every id filled in.
6. Delete the draft.
7. Report every id, and say each feature goes through `/define-feature`. Each decision is settled in its own session, with `/define-goal <decision ticket>`.

## Hand back to define-feature

Write `.devkit/drafts/<feature-slug>.md` in define-feature's draft format, with `Goal: none`, the confirmed read-back, and the goal draft's Decisions, Assumptions and Terms. Its Open questions are the goal draft's, plus Needs its own session and Passed down. Delete the goal draft, tell the user to run `/define-feature`, which resumes from it, and file nothing.

## Decide

One decision per session: the named decision ticket, and no other.

1. Read doc `goal` and Read the ticket: its question, why it needs its own session, and what it blocks.
2. Settle it the way interview-practice settles any question. A fact the decision waits on (what an API allows, what the code does now, what a vendor charges) is yours: look it up, with a sub-agent in a fresh context when it needs a long read outside the repo, and bring back what it found with its source. A choice is the user's: load `interview-practice` and `ddd-practice`, put it as a numbered question with a recommended answer and what each choice changes, and wait. Never answer it for the user.
3. If it still can't be settled (the user is waiting on someone), Comment what was found on the ticket, leave it open, and stop.
4. On an answer, Comment it on the ticket, then go straight into **Re-run** in this session with that answer.

## Re-run

For a goal that is filed, when a decision ticket has an answer in its comments, the user brings one, or **Decide** just settled one.

1. Read doc `goal`, run Children of the goal, and Read each decision ticket.
2. For every decision whose answer isn't recorded under Decisions, take the answer from the user or the ticket's comments, and write one line: the answer and a Why. Replace its `Pending:` line with it.
3. Interview only what the answers change, with `interview-practice` and `ddd-practice`: new split-shaping questions, in rounds, with a draft as above. Skip this if none arise.
4. Re-split. A Not yet split line that is now clear becomes a feature; one still waiting on another decision stays. A feature with only a stub intent may be updated or dropped. A feature that define-feature has already filled in is never edited here: if an answer affects it, say so and point to `/define-feature`.
5. Show the whole updated goal.md, with each new feature and its blockers, for one approval, as in step 5.
6. On a yes: Create the new features with stubs, Block, Write doc `goal`, and Close each decision whose answer is now recorded, with a comment naming its Decisions line. Run Newly unblocked on each, and list what it reports.
