---
name: make-spec
description: Turns a filed feature's intent doc into its spec doc (spec.md) - maps examples for each Rule, proposes one test seam, asks numbered questions only for the gaps the examples expose, and after one approval writes the spec with any glossary or intent changes. Use when the user wants to write, revise or approve the spec for a feature that already has an intent.
---

# Make spec

Load `tracker` for every tracker operation. If Devkit isn't set up, it stops and points to `/devkit-setup`.

Nothing goes into the repo or the tracker before the user approves at step 4. make-spec keeps no draft file: intent.md already holds the decisions, and the spec is quick to remake.

## 1. Start

- **Find the feature.** The user names it, or it is the only open one. If it is ambiguous, list the candidates and ask.
- **Read doc** `intent`. If the feature has none, or none is filed, stop and point to `/define-feature`; ask nothing and write nothing.
- **Read doc** `spec`. If one exists, go to **Revising an existing spec** below.
- Read `GLOSSARY.md` (or `GLOSSARY-MAP.md` and the context's glossary), if present. Look at the code and its tests enough to propose the seam.
- Load `sdd-practice` and `bdd-practice`. Don't load `interview-practice` or `read-back`: define-feature already settled the decisions, so start writing instead of interviewing.

## 2. Map and ask

Map each Rule's examples with bdd-practice and propose the test seam with sdd-practice. Then send one message holding:

- each Rule with its examples as draft scenario names;
- the proposed test seam, with its one-line why, for the user to confirm;
- numbered questions, each with a recommended answer on its ➡️ line, only for the gaps the mapping found.

```
❓ **Q1** - **<question title>**: <question body>

Changes: <what the answer changes in the spec>

➡️ <your recommended answer>
```

"Yes" to a question accepts its ➡️ answer, and a bare "yes" accepts every one and confirms the seam. Number questions on from the last round.

A question of meaning or naming loads `ddd-practice`, once, when the first one comes up. Ask it in this same round, not in a separate pass. Proposed glossary and ADR changes wait for step 4.

When the user answers, update the examples. Answers can expose new gaps: ask them in another round, and repeat until no question remains. If the mapping finds no gaps, skip this round and go to step 4: the one approval confirms the seam. If the user told you to decide the gaps yourself, don't ask: sdd-practice says how to mark them.

## 3. Answers that reach intent.md

- **An answer changes the feature's outcome** (what it is for: its Goal or Outcomes): stop and point to `/define-feature`. Don't patch the goal from here, and don't carry on with the spec.
- **An answer changes anything else in intent.md** (Rules, Scope, Decisions, Constraints, Done when): make the change in a copy of intent.md for step 4.
- **An answer settles a term**: ddd-practice proposes the glossary change.

## 4. Approve and write

When no question remains, show in one message:

- the whole spec.md, in sdd-practice's template;
- ddd-practice's glossary and ADR changes, in full, if any;
- the whole updated intent.md, if it changes.

Ask for one approval. If the user asks for any edit, make it, carry it into everything else that states the same fact (a changed expiry is in the spec, intent.md and the glossary), and show the whole thing again; an edit with "go ahead" still gets shown again. If an edit raises a question, go back to step 2.

On an explicit yes, and not before:

1. Write the glossary and ADR changes.
2. Write doc `intent`, if it changed.
3. Write doc `spec` with the approved spec.md.
4. Report every file and doc written.

## Revising an existing spec

Read the spec, and the follow-up ticket if the user named one. Run steps 2 to 4 for only the behaviour that changes, and show the whole revised spec. Keep each scenario's name wherever its behaviour is unchanged, because build named tests after them, and give a scenario whose behaviour changes a new name, so make-tickets sees it as unowned. Keep the earlier Resolved entries.
