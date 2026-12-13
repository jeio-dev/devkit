---
name: review-fix
description: Acts on inspect's findings for a Devkit PR or branch - fixes only the flagged findings, test-first where coverage is missing, with no new features or refactors, then hands back to inspect. Runs at most two fix rounds; after a third failing inspect it files each unresolved finding as a follow-up ticket (bug, spec-gap or unclear) under the feature, adds blocks-merge to blocking ones and puts the PR in draft. A finding that needs a spec change is filed as a follow-up in any round, never fixed in code. Use when inspect returned findings.
---

# Review fix

Load `tracker` for every tracker operation, and `tdd-practice` for the coding. If Devkit isn't set up, tracker stops and points to `/devkit-setup`.

Read `.devkit/config.yml` for `test`, `typecheck` (optional), `default_branch` and the tracker.

## 1. Find the findings

Find the work as inspect does: the PR or branch the user names, else the current branch (locally, from `default_branch`, the only issue in progress with a `pr:`). Check out the branch, find its ticket and feature (tracker's Work on a branch), and Read the ticket with its comments. Take the latest `inspect round` comment (tracker's Review records):

- **None**: nothing to fix yet. Point to `/inspect`, and stop.
- **A pass**: nothing to fix. Point to `/close`, and stop.
- **Findings, and a `review-fix` comment already follows it**: inspect hasn't run since. Point to `/inspect`, and stop.
- **Findings**: N is that comment's round. At round 1 or 2, go to **Fix**. At round 3, go to **File**.

A finding marked `Fix: needs a spec change`, or one that can't be fixed without contradicting the spec, is never fixed in code. File it now, as in **File**, at any round, and record it in that round's comment.

## Fix

A fix round runs only the numbered findings, one at a time, in order. The record's `### Notes` are not findings: never fix or file them.

1. **Missing coverage.** Run tdd-practice: write the test named exactly after the scenario at the spec's test seam, watch it fail for the right reason, then write the smallest fix. If it passes straight away, break the code to prove it can fail, then restore it.
2. **Anything else** (a standard, a weakened test): make the smallest change that resolves the finding, and keep the tests green. Never weaken a test to get green.
3. Commit each finding on its own, "Fix inspect finding <n>: <what>", staging the code and tests by path. Never `git add -A`.

Touch nothing else: no new feature, no refactor, no cleanup of what inspect didn't flag. Mention anything you noticed in the report, and leave it.

Then run the full `test` command and `typecheck` if set; if tests fail for missing dependencies, run the install command the lockfile implies. On GitHub, `git push`. Comment `review-fix round <N>: fixed <numbers>` on the ticket, with what was not fixed and why and any follow-up filed, and locally commit that file by path.

Report, and point back to `/inspect`; a fresh session is fine.

## File

File as follow-ups all of the latest inspect's findings at round 3, and at round 1 or 2 only the ones that can't be fixed in code.

1. Create a ticket under the feature, titled by the finding, with a body that starts `Found in: <ticket id> (<PR or branch>)` and then the finding as inspect wrote it.
2. Label it with the first that fits, by the cause, not the symptom:
   - `bug`: the spec says what is right, and the code is wrong. It re-enters at `/build`.
   - `spec-gap`: the spec misses the case or contradicts itself. It re-enters at `/spec-out`.
   - `unclear`: nobody can say what correct is. It re-enters at `/define-feature`. Pick it when you can't choose between the others.
3. A blocking finding also gets `blocks-merge`.
4. If any is blocking, Draft the PR. (Locally there is no PR: `blocks-merge` alone holds `/close`.)

Write no code and no test. At round 3, comment `review-fix: filed follow-ups` on the ticket, one line per finding and its follow-up. Earlier, the round's comment records them instead (see **Fix**), so the round count doesn't restart. Locally, commit the new tickets and the comment's file by path.

Report each follow-up and its label. A blocking follow-up must be fixed, and the PR made ready, before `/close` will merge. Non-blocking ones merge with the PR and stay open in the backlog. Say which labels came up: debrief reads them.
