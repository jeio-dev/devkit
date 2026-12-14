---
name: build
description: Builds one ticket of a Devkit feature test-first - takes the named ticket, resumes one already in progress, or takes the feature's next ready one (or the whole spec when there are no work tickets), branches off the default branch, writes one acceptance test per scenario with tdd-practice, runs the full tests, and opens a ready PR (or records the branch in local mode). Stops for a manual ticket, a blocked ticket, a missing spec or a spec gap. Use when the user wants to build, implement or code a ticket or feature that has a spec.
---

# Build

Load `tracker` for every tracker operation, `tdd-practice` for the coding, and `pr-practice` for the PR's title and body. If Devkit isn't set up, tracker stops and points to `/devkit-setup`.

Read `.devkit/config.yml` for `test`, `typecheck` (optional), `default_branch`, the tracker, and `github.repo` and `github.merge_method`.

Build runs to the end without asking. It stops only where **Stops** says.

## 1. Pick the work

1. **Find the feature.** The feature the user named, or the Parent of the ticket they named. If they named neither, take the only feature that has a spec and open work. If several do, list them and ask.
2. Read doc `spec`. No spec: stop, say build needs one, and point to `/make-spec`. Start nothing and file nothing.
3. Run Children of the feature, then take the first of these that applies:
   1. The ticket the user named.
   2. No work tickets (tracker says what they are), and the feature isn't done: the whole spec is one ticket, the feature issue itself.
   3. A child already in progress: resume it, on its existing branch.
   4. Next ready, passing over `spec-gap` and `unclear` follow-ups: they re-enter at spec-out and define-feature, not here.
   5. Nothing is ready: list the open children and their blockers, and stop.

The ticket owns the scenarios its body lists. A whole-spec feature owns every scenario in the spec. A follow-up owns the scenario its finding cites; a finding that cites a standard instead is fixed with the smallest change that resolves it, as review-fix fixes one.

## 2. Stops

Check these before Start, in order. A stop writes no code, no tests and no tickets.

- **Not a build follow-up.** A named `spec-gap` follow-up re-enters at `/spec-out`, and an `unclear` one at `/define-feature`. Point there, and stop.

- **Manual ticket.** If it has the `manual` label, show its `## Manual steps` and wait until the user says they're done. Don't Start it before then. If it owns no scenarios, Close it then (no PR will) and take Next ready; otherwise build it.
- **Open blockers.** If the user named a ticket and Open blockers lists any, list them and ask what to do.
- **Spec gap.** For each owned scenario, read what it needs in order to pass. If it needs behaviour that no scenario covers and the code lacks (say its Given needs a state nothing at the seam can produce), stop. That holds even when you could build the behaviour to set up the Given: no scenario says how it should work, so building it is guessing. Name the missing behaviour, call it a spec gap, and point to `/make-spec`. Don't guess the behaviour or add a scenario.

Make these checks even when something else will stop the build too, such as a missing tool, and report every stop that applies.

These two can also turn up after the build has begun. Stop the same way, and leave the work already committed:

- **A spec gap**, as above.
- **A test wrong against the spec.** tdd-practice stops when a test can't pass without contradicting the spec. Say what the test expects and what the spec says, call it a spec gap, and point to `/make-spec`.

## 3. Start

When resuming, skip Start: switch to the ticket's existing branch (in local mode its `pr:` names it), run the tests and go on from there.

1. Count the issues already in progress with List in progress. If two or more, warn once that the limit is 2, then carry on.
2. Name the branch `<feature-slug>` for a whole-spec feature, `<feature-slug>-<ticket-slug>` for a ticket. In local mode the slugs are the feature's folder name and the ticket file's name, each without its `NNN-`. In GitHub mode each is the issue title in kebab-case.
3. **Local mode.** On `default_branch`, Start the ticket and Link PR with the branch name: the ticket's `pr:` field, or intent.md's for a whole-spec feature (add the field if it's missing). Commit both in one commit, "Start <ticket>", with any uncommitted changes make-spec or define-feature left to this feature's intent.md, spec.md or the glossary. Stage those files by path. The default branch then shows the work as started, so List in progress, Next ready and resume see it there.
4. **GitHub mode.** Start the ticket.
5. Branch off `default_branch`. If the branch already exists, switch to it: it holds earlier work. Run the tests and go on from there.

**A `blocks-merge` follow-up**, or a ticket filed for one (its body starts with `Found in:` and it has `blocks-merge`), is built on the branch its `Found in:` line names, so the fix lands in the PR it holds back. Instead of steps 2, 3 and 5, Check out that branch; in local mode the follow-up's file exists only there. Start it and Link PR on that branch: locally, set its `pr:` to the branch and commit "Start <ticket>" there; on GitHub, add its `Closes #<n>` line to that PR's body.

## 4. Build

The test seam is the spec's Test seam. Only if the spec has none, pick the highest existing public interface and state it in one line.

Run tdd-practice over the owned scenarios. It owns the TDD rules; this step owns the commands and commits.

A ticket whose body says "Owns no scenarios" (Prefactor, Expand, Migrate batch, Contract, Integrate) has no acceptance tests to write: make the change its body line names in small refactor steps, each committed with every existing test green, and change no behaviour. Its PR's table says "Owns no scenarios" and names that line.

A **green step** is a point where every test passes, except the current scenario's acceptance test, which may stay red while its inner unit cycles run.

- In cycles, run the `typecheck` command if config sets one, and the single test file. If it sets none, skip it; don't look for one in the project's files.
- Commit at each green step. Each refactor is its own commit. Stage only the code and tests by path; never `git add -A`.
- Before finishing, run the full `test` command. Fix failures through tdd-practice; never by weakening a test. If it fails for missing dependencies, run the install command the lockfile implies (`npm ci` for `package-lock.json`).

Note behaviour that no scenario covers and no owned scenario needs. It is a spec gap to report, not a stop, and not a ticket: review-fix files those later.

## 5. Finish

Don't review your own work. build doesn't close the tickets it builds: close does, on merge in GitHub mode and by marking them done when it merges the branch in local mode.

Make a table of every owned scenario and the test file and title that covers it.

**GitHub.** Push the branch and open a ready PR, not a draft (draft is review-fix's for `blocks-merge`), against `default_branch`:

- Write its title and body with pr-practice, giving it the ticket, the scenario table and any spec gaps. The body ends with Link PR (`Closes #<n>` for the ticket, or for the feature when it's a whole-spec feature).
- Report the PR link.

**Local.** Don't push and don't open a PR: Start already recorded the branch in `pr:`. Report the branch, the scenario table and any spec gaps.

**Built on a `Found in:` branch.** On GitHub, push to the existing PR and open no new one, and update its body with pr-practice; leave it in draft, since close asks to make it ready. Locally, report the branch.

Either way, end by pointing the user to `/inspect` next.
