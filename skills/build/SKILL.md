---
name: build
description: Builds one ticket of a Devkit feature test-first - takes the named ticket or the feature's next ready one (or the whole spec when there are no tickets), branches off the default branch, writes one acceptance test per scenario with tdd-practice, runs the full tests, and opens a ready PR (or records the branch in local mode). Stops for a manual ticket, a blocked ticket, a missing spec or a spec gap. Use when the user wants to build, implement or code a ticket or feature that has a spec.
---

# Build

Load `tracker` for every tracker operation, and `tdd-practice` for the coding. If Devkit isn't set up, tracker stops and points to `/devkit-setup`.

Read `.devkit/config.yml` for `test`, `default_branch`, the tracker, and `github.repo` and `github.merge_method`.

Build runs to the end without asking. It stops only where **Stops** says.

## 1. Pick the work

1. Read the feature (the named ticket's parent, or the feature the user named), then Read doc `spec`. No spec: stop, say build needs one, and point to `/make-spec`. Start nothing and file nothing.
2. Take the ticket the user named. Otherwise take Next ready among the feature's tickets (Children). If none is ready, list the open tickets and their blockers, and stop.
3. If the feature has a spec and no tickets, the whole spec is one ticket: the feature issue itself.

The ticket owns the scenarios its body lists. A whole-spec feature owns every scenario in the spec.

## 2. Stops

Check these before Start, in order. A stop writes no code, no tests and no tickets.

- **Manual ticket.** If it has the `manual` label, show its `## Manual steps` and wait until the user says they're done. Don't Start it before then. If it owns no scenarios, Close it then (no PR will) and take Next ready; otherwise build it.
- **Open blockers.** If the user named a ticket and Open blockers lists any, list them and ask what to do.
- **Spec gap.** For each owned scenario, read what it needs in order to pass. If it needs behaviour that no scenario covers and the code lacks (say its Given needs a state nothing at the seam can produce), stop. Name the missing behaviour, call it a spec gap, and point to `/make-spec`. Don't guess the behaviour or add a scenario.

If a spec gap turns up after the build has begun, stop the same way and leave the work already committed.

## 3. Start

1. Count the issues already in progress (List open, for those marked in-progress). If two or more, warn once that the limit is 2, then carry on.
2. Start the ticket.
3. Branch off `default_branch`: `<feature-slug>` for a whole-spec feature, `<feature-slug>-<ticket-slug>` for a ticket. Slugs are kebab-case, without any ticket number. If the branch already exists, switch to it: it holds earlier work. Run the tests and go on from there.

## 4. Build

The test seam is the spec's Test seam. Only if the spec has none, pick the highest existing public interface and state it in one line.

Run tdd-practice over the owned scenarios. It owns the TDD rules; this step owns the commands and commits:

- In cycles, run the project's typecheck (if it has one) and the single test file.
- Commit at each green step. Each refactor is its own commit.
- Before finishing, run the full `test` command. Fix failures through tdd-practice; never by weakening a test. If it fails for missing dependencies, install them.

Note behaviour that no scenario covers and no owned scenario needs. It is a spec gap to report, not a stop, and not a ticket: review-fix files those later.

## 5. Finish

Don't review your own work, and don't Close the ticket: close does that on merge.

Make a table of every owned scenario and the test file and title that covers it.

**GitHub.** Push the branch and open a ready PR, not a draft (draft is review-fix's for `blocks-merge`), against `default_branch`:

- Title it after the ticket. With `squash` merges, the title and body become the commit, so make them stand alone.
- Body: the scenario table, then Link PR (`Closes #<n>` for the ticket, or for the feature when it's a whole-spec feature), then a "Spec gaps" section if any.
- Report the PR link.

**Local.** Don't push and don't open a PR. Link PR with the branch: the ticket's `pr:` field, or intent.md's for a whole-spec feature (add the field if it's missing). Report the branch, the scenario table and any spec gaps.
