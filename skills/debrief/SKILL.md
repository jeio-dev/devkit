---
name: debrief
description: Looks back over a Devkit feature or goal for what went wrong, traces each lesson to a concrete moment (inspect findings, follow-ups, spec gaps, the git log, the session), and proposes one routed change per lesson - an automated check, a coding standard, a navigation pointer, a tracker convention, a glossary entry, wider access, or a drafted issue for the Devkit repo. Nothing changes until the user picks. At goal level it also promotes patterns that repeated across feature debriefs and prunes stale or duplicated instructions-file lines. Use when close points to it, or when the user wants to review what went wrong and stop it recurring.
disable-model-invocation: true
---

# Debrief

Load `tracker` for every tracker operation. If Devkit isn't set up, it stops and points to `/devkit-setup`. Load `ddd-practice` only when a lesson routes to the glossary: it words the entry. Load `writing-practice` before wording a line for the instructions file, `CODING_STANDARDS.md` or `.devkit/tracker.md`, and before goal-level pruning.

Read `.devkit/config.yml` for `instructions`, `test`, `typecheck` (optional) and `default_branch`.

debrief proposes. It changes no file, standard, check or tracker record until the user picks at step 4.

## 1. Level and evidence

The level is the one the user or close names: **feature** or **goal**, with the feature or goal id close gave. If none is named, a named goal is goal level and a named feature is feature level; otherwise the feature of the current branch is feature level. If that is unclear, ask.

- **Feature.** Read the feature with its comments, run Children and Read each ticket with its comments: inspect and review-fix records, follow-ups (`bug`, `spec-gap`, `unclear`) and their `Found in:` lines. Read doc `spec` for what Resolved says. Read `git log` of the work. Read the inspect records' `### Notes`: a smell noted in more than one round is a signal. Use the session too, if the conversation holds it, including what the user corrected.
- **Session logs, feature level.** The build, inspect and review-fix sessions are usually gone from this conversation. Start one sub-agent, in a fresh context, to search the saved Claude Code logs: the folders under `~/.claude/projects/` whose names start with this repo's path with `/` turned into `-` (worktree sessions have their own folders with the same start). Give it the feature's branch names and ticket ids to match on, and ask for quoted moments with their session id: user corrections, failed commands, expensive or repeated tool calls, and long searches for a file or fact. If it finds none, say so and go on with the tracker evidence.
- **Goal.** Read the goal with its comments and run Children. Read each feature with its comments for its `debrief: feature` record (tracker's Debrief records). Say which features have none; don't rebuild them here.

## 2. Find lessons

A lesson is something that went wrong or cost time, tied to a **moment**: a ticket, inspect round and finding, follow-up, commit or quoted line from the session. No moment, no lesson. Signals: a finding raised in several rounds, a review-fix round that fixed nothing, a follow-up (each label says which earlier step missed it), a stop at build, a revert or fix-up in the log, a tool call that was expensive or repeated (a whole-file read of a huge log, the same search five times).

If nothing went wrong, say so and invent nothing: Comment `debrief: feature` (or `goal`) and `No lessons.`, and stop.

## 3. Route

Give each lesson one change, from this table:

| Lesson | Goes to |
|---|---|
| A mistake a tool could catch | An automated check: lint rule, test, hook or CI step |
| A judgement call the reviewer missed | `CODING_STANDARDS.md`, which inspect reads |
| Took long to find a file or fact | A navigation pointer in the instructions file |
| A tracker convention | `.devkit/tracker.md` |
| A domain misunderstanding | A glossary entry, proposed with `ddd-practice` |
| Needed information it couldn't reach | Wider access: an allowlist rule, or a log teed to a file |
| An expensive or repeated tool call | A cheaper path: an allowlist rule, a small script, or a Devkit issue if a Devkit skill caused it |
| A flaw in how a Devkit skill works | A drafted issue for the Devkit repo |
| A one-off, unlikely to repeat | Nowhere |

- If a written rule already covered it and was broken anyway, a new written line won't help: make it a check.
- **Check what exists first.** Before proposing a check, read the repo's own check commands (the `package.json` or build tool's lint, check and test scripts, any CI workflow, any git hooks). A check that exists but isn't wired up, or is broken, is the finding, not a new one. Build a check with the repo's own tooling.
- **No guardrail.** If any lesson routes to a check, or at goal level always, see whether anything runs the `test` command on its own (a pre-commit hook or a CI job). If nothing does, propose it as its own item, with the cheapest fix the repo's setup allows: a check nothing runs can be skipped.
- The instructions file holds pointers and little else. A judgement rule there belongs in `CODING_STANDARDS.md`. A setup step (run this once after cloning) belongs in the repo's own setup, such as a `prepare` script, so it runs without anyone reading it.
- **Devkit flaws.** Never edit an installed Devkit skill: plugin updates overwrite it. Draft the issue for the user to file, never filing it: a title, the skill, what happened, the moment, the change wanted. Describe the skill's behaviour, with no code, names or other details from this repo.
- **Feature level** proposes only lessons that are obvious and clearly repeatable. Any other lesson is recorded and not proposed.
- **Goal level** also promotes: a lesson that shows up in two features, or came back after an earlier route, is proposed. A lesson seen once stays recorded.

**Pruning, goal level.** Read the `instructions` file, and propose removing or moving each line that is stale (it names a file, script or command that is gone: check), duplicated (another line, `CODING_STANDARDS.md` or a check already says it), a no-op (it tells the agent what it would do anyway), or a judgement rule that belongs in `CODING_STANDARDS.md`. Quote the line and give the reason. Leave the `## Devkit` block alone. Without pruning the file grows until it is ignored.

**Wording.** Word each line proposed for the instructions file, `CODING_STANDARDS.md` or `.devkit/tracker.md` with writing-practice.

## 4. Propose and wait

Send one message of numbered items, most severe first: the lesson, its moment, its route, and the change in full (the file and the exact text or rule, or the issue draft). Ask which to apply: numbers, all or none. Stop.

## 5. Apply

Do only what was picked, in each route's home:

- **Check**: write it with the repo's own tooling and run `test` (and `typecheck`). If it fails on existing code, say so and don't fix unrelated code.
- **Standard**: add the line to `CODING_STANDARDS.md`, creating it if absent.
- **Pointer**: add one line to the `instructions` file, outside the `## Devkit` block.
- **Tracker convention**: edit `.devkit/tracker.md`, leaving its version line alone.
- **Glossary**: write the entry ddd-practice proposed, in its glossary format.
- **Access**: add the allowlist rule or script the user picked.
- **Devkit issue**: show the final text again, to file. Write it nowhere.
- **Pruning**: remove or move the picked lines.

Then record it: Comment on the feature, or on the goal at goal level, as tracker's Debrief records say, with every lesson and what happened to it (picked ones applied, the rest not picked or recorded only). Commit nothing: list the files changed and tell the user to commit them.
