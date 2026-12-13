---
name: inspect
description: Reviews a Devkit PR or branch in two fresh-context sub-agents, against the spec and against the repo's standards - every scenario the ticket owns needs a passing test named after it at the spec's test seam, and the diff must follow CODING_STANDARDS.md (or whatever the repo documents), with code smells kept as notes. Records a pass, or numbered findings for review-fix, as a comment on the ticket, and counts the round. Use when build has finished a ticket and the PR or branch is ready for review, or after review-fix.
---

# Inspect

Load `tracker` for every tracker operation. If Devkit isn't set up, it stops and points to `/devkit-setup`.

Read `.devkit/config.yml` for `test`, `typecheck` (optional), `default_branch` and the tracker. inspect reviews, through two sub-agents; it changes no code and writes no test. Its only writes are the record in step 3.

## 1. Find the work

- Take the PR or branch the user names, else the current branch. Locally, if that is `default_branch`, run List in progress and take the only issue with a `pr:`; if there are several, list them and ask. Find PR and Check out. If there is none, ask which.
- Find the ticket and feature as tracker's Work on a branch says. Read the ticket with its comments.
- Read doc `spec`. If there is none, stop and point to `/make-spec`.
- The ticket owns the scenarios its body lists; a whole-spec feature owns every scenario. Each other issue the branch builds (tracker's Work on a branch) adds what it owns: a ticket's scenarios, or a follow-up's finding, which must be resolved, and the scenario it cites, if any.
- The standards are `CODING_STANDARDS.md` if present, else the conventions the repo documents (the instructions file, README, CONTRIBUTING, lint and format config). Read `GLOSSARY.md` if present.
- The **round** is N in tracker's Review records.
- Run Children of the feature, and read the other open follow-ups: a finding one of them already covers is not raised again.

## 2. Check

Run the `test` command, and `typecheck` if config sets one, and note which tests pass and fail. If tests fail for missing dependencies, run the install command the lockfile implies (`npm ci` for `package-lock.json`). A test or typecheck failure is a finding.

Then start two sub-agents together, each in a fresh context, so the review never sees how the code was built. Give both the Diff command, the commit list and the finding format below. Neither changes code. Don't review the diff yourself in this session.

**Spec agent.** Also give it: the test results, the ticket body (what it owns, as found in step 1), Read doc `spec` (the path or the text), and `GLOSSARY.md` if present. It checks:

1. **Scenarios.** Each owned scenario has a test titled exactly as the scenario, at the spec's Test seam (it calls that public interface, not internals), and it passes. A missing, skipped or failing test is a finding.
2. **Tests kept honest.** An assertion in the diff that was removed, loosened or skipped, or an expected value copied from actual output, is a finding.
3. **Scope.** Behaviour the diff adds that no owned scenario covers, including what build listed under the PR's Spec gaps, is a finding whose fix is a spec change. Code unrelated to the ticket is a finding too; its fix is removing it.
4. **No scenarios.** A ticket whose body says "Owns no scenarios" (Prefactor, Expand, Migrate batch or Contract) must change no behaviour: every test that passed before still passes unchanged, and the change does what its body line says. Anything else is a finding.

**Standards agent.** Also give it: the standards files found in step 1, the glossary's `_Avoid_` lists, and the smell list below, pasted in full. It checks:

1. **Standards.** Anything in the diff that breaks the standards. A term from a glossary `_Avoid_` list in code, tests or messages counts.
2. **Smells.** Each smell from the list it sees in the diff, quoting the hunk, as a **note**, never a finding. A documented standard overrides a smell; skip anything tooling already enforces.

Brief both: say only what you can point to, no taste beyond the standards and the smell list, under 400 words.

### Finding format

Each finding is tagged `[blocking]` or `[non-blocking]`:

```
[blocking] <what is wrong>. Where: <file:line>. Cites: <the scenario's name, the standard, or "no scenario">. Fix: <what makes it pass>.
```

- **Blocking**: a scenario is unmet, untested or failing, a test was weakened, a no-scenarios ticket changed behaviour, or a standard marked as a must (or any correctness or security rule) is broken.
- **Non-blocking**: any other standards finding, and behaviour no scenario covers.
- Write `Fix: needs a spec change` where the code can't be the fix: behaviour no scenario covers, or a test the spec contradicts.

A note reads `possible <smell>: <where>. <how to fix>`. Notes never count: review-fix doesn't fix or file them, and they don't stop a pass. debrief reads them.

### Smell list

From Fowler's _Refactoring_, ch. 3. Each is a heuristic, worded "possible …".

- **Mysterious Name**: a name that doesn't say what it does or holds. Rename it.
- **Duplicated Code**: the same logic shape in more than one hunk or file. Extract it and call it from both.
- **Feature Envy**: a function that uses another object's data more than its own. Move it onto that data.
- **Data Clumps**: the same few fields or params travelling together. Bundle them into one type.
- **Primitive Obsession**: a primitive standing in for a domain concept. Give the concept its own small type.
- **Repeated Switches**: the same switch or if-cascade on the same type in several places. Use one map or polymorphism.
- **Shotgun Surgery**: one logical change scattered across many files. Gather what changes together.
- **Divergent Change**: one module edited for several unrelated reasons. Split it.
- **Speculative Generality**: abstraction or parameters the spec doesn't need. Inline it back.
- **Message Chains**: long `a.b().c().d()` walks. Hide the walk behind one method.
- **Middle Man**: something that mostly delegates onward. Call the real target.
- **Refused Bequest**: an implementer ignoring most of what it inherits. Use composition.

### Collect

Drop any finding an open follow-up already covers. Number the rest across both agents, Spec first, without reranking between them.

## 3. Record

Comment on the ticket, in both modes, as tracker's Review records say: `inspect round <N>: pass`, or `inspect round <N>: findings`, then the findings under `### Spec` and `### Standards` (write `None.` under an empty one), then any notes under `### Notes`. A round with only notes is a pass. Locally, commit that file on the branch, "Record inspect round <N>", staged by path. Make no other commit.

## 4. Hand off

- **Pass**: say so, and point to `/close`.
- **Findings, round 1 or 2**: list them and point to `/review-fix`. A fresh session is fine: it reads the record from the ticket.
- **Findings, round 3 or later**: say this is the third inspect, so `/review-fix` files the unresolved findings as follow-up tickets instead of fixing them.
