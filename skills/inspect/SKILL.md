---
name: inspect
description: Reviews a Devkit PR or branch against the spec and the repo's standards - every scenario the ticket owns needs a passing test named after it at the spec's test seam, and the diff must follow CODING_STANDARDS.md (or whatever the repo documents). Records a pass, or numbered findings for review-fix, as a comment on the ticket, and counts the round. Use when build has finished a ticket and the PR or branch is ready for review, or after review-fix.
---

# Inspect

Load `tracker` for every tracker operation. If Devkit isn't set up, it stops and points to `/devkit-setup`.

Read `.devkit/config.yml` for `test`, `typecheck` (optional), `default_branch` and the tracker. inspect reviews; it changes no code and writes no test. Its only writes are the record in step 3.

## 1. Find the work

- Take the PR or branch the user names, else the current branch. Locally, if that is `default_branch`, run List in progress and take the only issue with a `pr:`; if there are several, list them and ask. Find PR and Check out. If there is none, ask which.
- Find the ticket and feature as tracker's Work on a branch says. Read the ticket with its comments.
- Read doc `spec`. If there is none, stop and point to `/make-spec`.
- The ticket owns the scenarios its body lists; a whole-spec feature owns every scenario. Each other issue the branch builds (tracker's Work on a branch) adds what it owns: a ticket's scenarios, or a follow-up's finding, which must be resolved, and the scenario it cites, if any.
- The standards are `CODING_STANDARDS.md` if present, else the conventions the repo documents (the instructions file, README, CONTRIBUTING, lint and format config). Read `GLOSSARY.md` if present.
- The **round** is N in tracker's Review records.
- Run Children of the feature, and read the other open follow-ups: a finding one of them already covers is not raised again.

## 2. Check

Run the `test` command, and `typecheck` if config sets one. If tests fail for missing dependencies, run the install command the lockfile implies (`npm ci` for `package-lock.json`). Read the diff (Diff) and check:

1. **Scenarios.** Each owned scenario has a test titled exactly as the scenario, at the spec's Test seam (it calls that public interface, not internals), and it passes. A missing, skipped or failing test is a finding.
2. **Tests kept honest.** An assertion in the diff that was removed, loosened or skipped, or an expected value copied from actual output, is a finding.
3. **Standards.** Anything in the diff that breaks the standards. A term from a glossary `_Avoid_` list in code, tests or messages counts.
4. **Scope.** Behaviour the diff adds that no owned scenario covers, including what build listed under the PR's Spec gaps, is a finding whose fix is a spec change. Code unrelated to the ticket is a finding too; its fix is removing it.

A test or typecheck failure is a finding too. Say only what you can point to: no taste beyond the standards.

Number each finding, tagged `[blocking]` or `[non-blocking]`:

```
1. [blocking] <what is wrong>. Where: <file:line>. Cites: <the scenario's name, the standard, or "no scenario">. Fix: <what makes it pass>.
```

- **Blocking**: a scenario is unmet, untested or failing, a test was weakened, or a standard marked as a must (or any correctness or security rule) is broken.
- **Non-blocking**: any other standards finding, and behaviour no scenario covers.
- Write `Fix: needs a spec change` where the code can't be the fix: behaviour no scenario covers, or a test the spec contradicts.

## 3. Record

Comment on the ticket, in both modes, as tracker's Review records say: `inspect round <N>: pass`, or `inspect round <N>: findings` and the findings. Locally, commit that file on the branch, "Record inspect round <N>", staged by path. Make no other commit.

## 4. Hand off

- **Pass**: say so, and point to `/close`.
- **Findings, round 1 or 2**: list them and point to `/review-fix`. A fresh session is fine: it reads the record from the ticket.
- **Findings, round 3 or later**: say this is the third inspect, so `/review-fix` files the unresolved findings as follow-up tickets instead of fixing them.
