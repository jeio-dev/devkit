# Evals

Each case is a folder with `prompt.md` (the user's message, plus run limits in the frontmatter) and `graders/criteria.md` (what a passing reply does). Cases that run in the fixture also have a `case.yaml`, which names the case and its `scaffold.sh`. This is the layout `claude plugin eval` reads.

- `read-back/`: cases for `read-back`, reached through define-feature.
- `interview-practice/`: cases for `interview-practice`, reached through define-feature.
- `ddd-practice/`: cases for `ddd-practice`, reached through define-feature.
- `define-feature/`: cases for `define-feature`. `resume-from-draft`, `approval-before-writing` and `reentry-on-unclear` also add files to the fixture in their `scaffold.sh`.
- `define-goal/`: cases for `define-goal`. define-goal is run only by the user, so every case's prompt starts with `/define-goal`, and `trigger-no-plain-breakdown` checks that a plain request doesn't load it. `works-an-open-decision` uses the same filed goal as `rerun-after-a-decision-is-settled`, with no answer yet. `settles-split-questions-first` and `decision-ticket-for-own-session` carry the interview so far in the prompt. `resume-from-goal-draft`, `approved-goal-is-filed` and `rerun-after-a-decision-is-settled` add a goal draft or a filed goal (with a pending billing decision) to the fixture in their `scaffold.sh`.
- `make-spec/`: cases for `make-spec`. Except `no-intent-points-to-define-feature`, each `scaffold.sh` adds a filed password-reset feature with `fixtures/add-password-reset-feature.sh`.
- `sdd-practice/`: cases for `sdd-practice`, reached through make-spec.
- `bdd-practice/`: cases for `bdd-practice`, reached through make-spec.
- `build/`: cases for `build`. The cases that stop and ask need no Bash. `whole-spec-is-one-ticket`, `next-ready-ticket-gets-its-own-branch` and `wip-limit-warns-and-continues` build in a git repo on `main`, so they need `--allow-tools Bash`.
- `make-tickets/`: cases for `make-tickets`. `approved-plan-is-filed-in-order` carries an approved plan in its prompt and checks the tickets written. `prefactor-ticket-comes-first` checks that sign-up's inline password rule is moved out first.
- `spec-out/`: cases for `spec-out`. Three carry make-spec's finished run in the prompt, so the case starts where make-tickets takes over.
- `inspect/`: cases for `inspect`. `reviews-in-two-fresh-sub-agents` checks the Spec and Standards sub-agents; `smell-is-a-note-not-a-finding` builds with `--murky-name`. Each `scaffold.sh` builds a git repo with the feature built on its branch (`--built`), which stays checked out, so every case needs `--allow-tools Bash` and network for `npm ci`.
- `review-fix/`: cases for `review-fix`. They start from a built branch with inspect's comments already on the feature (`--history`). Cases that fix code need `--allow-tools Bash` and network for `npm ci`.
- `close/`: cases for `close`. `trigger-no-plain-merge` needs no fixture state and checks that a plain request doesn't load it; close is run only by the user. They start from a built branch in local mode, so a merge is a local `git merge` on `main`. All need `--allow-tools Bash`.
- `debrief/`: cases for `debrief`. debrief is run only by the user, so prompts start with `/debrief`, and `trigger-no-plain-retro` checks that a plain request doesn't load it. `searches-session-logs` and `no-guardrail-is-raised-with-a-check` use the same merged-ticket fixture as `proposes-routed-changes-and-waits`. The feature cases start from ticket 001 merged on `main` after three inspect rounds on one finding, with follow-up 003 open (`--history round-3-filed-non-blocking`), and `devkit-flaw-becomes-a-draft-issue` adds a second inspect finding filed as spec-gap follow-up 004, the moment its prompt recalls; `goal-promotes-repeats-and-prunes` builds a closed goal with `debrief: feature` records and an `AGENTS.md` with stale lines, and `nothing-went-wrong` merges a clean feature. All need `--allow-tools Bash` for `git log`.
- `tdd-practice/`: cases for `tdd-practice`, reached through build. All need `--allow-tools Bash`. `fixes-the-code-not-the-assertion` starts from earlier unfinished work on branch `password-reset`.
- `pr-practice/`: cases for `pr-practice`, from a plain request for a PR body on a built branch (`--built ok`, and `--built uncovered` for the spec gap), since local mode opens no PR. Both need `--allow-tools Bash`, and check that nothing is pushed.
- `writing-practice/`: cases for `writing-practice`, from a plain request to draft a CLAUDE.md. It needs no fixture. debrief's `goal-promotes-repeats-and-prunes` also checks that debrief loads it for pruning.
- `devkit-setup/`: cases for `devkit-setup`. These don't use the fixture: each case's `scaffold.sh` builds a small git repo in the state the case needs, so run them with `--scaffold --allow-tools Bash Write Edit`.

## One prompt per case

The runner sends one user message per case. An interview runs over several turns, so cases that test a later turn write the conversation so far into the prompt, then ask Claude to continue. Each case tests one reply.

## Fixture

Every case outside `devkit-setup/` runs inside a copy of `fixtures/password-reset/`, a small sample app shared by every Devkit skill's evals. It has email and password sign-up and sign-in, and no password reset. Cases rely on these facts about it:

- Tests use vitest with in-memory stores: `npm test`.
- Mail goes through `src/mail/send.ts`.
- Users and sessions are stored in Postgres through Prisma (`prisma/schema.prisma`).
- Passwords are hashed with bcryptjs at cost 10 (`src/auth/password.ts`). `npm run bench:login -- --cost N` times the check.
- Devkit is installed with the local tracker: `.devkit/config.yml`, `.devkit/tracker.md`, a Devkit block in `AGENTS.md`, and `.devkit/drafts/` in `.gitignore`. No feature is filed yet.

`fixtures/add-password-reset-feature.sh` adds a filed local password-reset feature on top of the copy: its intent.md, and on request the glossary, a spec, tickets, two in-progress features, a git repo, a goal around the feature, Manual steps, a tenth scenario and `CODING_STANDARDS.md`. With `--built` it also leaves the feature built as build would: started on `main`, with its code and tests on its branch, and with `--history` the inspect and review-fix comments of earlier rounds. Its header lists the options. Every sdd-practice, bdd-practice, build, tdd-practice, make-tickets, spec-out, inspect, review-fix, close and feature-level debrief case uses it, and so does every make-spec case except `no-intent-points-to-define-feature`, so they share one intent and one spec.

Change the fixture only together with the cases that depend on it. Run `npm install` in it before the first run.

Move the fixture's `node_modules` out of `evals/` before any run: the runner refuses every case while it is there, because npm's hard-linked `.bin` files count as one file reachable by two names.

Each case's `scaffold.sh` first runs `fixtures/use-password-reset.sh`, which copies the fixture, without `node_modules`, into the run's working directory. The runner starts every case in an empty temporary directory, so without the copy the skills find no `.devkit/` and stop. Because of this, every run needs `--scaffold`. The copy has no `node_modules`, so a case that runs `npm test` or the bench (`interview-practice/experiments-settle-forks`) still has to install them. The building `build` cases and the `tdd-practice` cases run the install (`npm ci`) themselves, which needs network.

## Run in Claude Code

Devkit targets Claude Code, so this is the run that counts. Run each case on Haiku, Sonnet and Opus. The runner also runs every case without the skill, as a baseline, and reports the difference.

```bash
claude plugin eval <path-to-devkit> --eval-dir evals --model haiku --scaffold --no-publish --allow-tools Write Edit
```

`--allow-tools Write Edit` grants what the cases' `allowed_tools` list: the runner withholds Write and Edit without it, and then a case that checks nothing was written passes for free. `--no-publish` keeps the HTML report local. `--case` matches the `name` in `case.yaml` (such as `read-back-hedge-is-not-agreement`), not the folder name. Cases that grant Bash refuse to run while `~/.docker` holds a symlink (Docker Desktop on WSL puts one under `contexts`). Without it, the report is published to claude.ai. `interview-practice/experiments-settle-forks`, the `tdd-practice` cases and the three building `build` cases need Bash: add it to the grant (`--allow-tools Bash Write Edit`).

## Run by hand in another tool (such as Antigravity)

This is a portability check only. Results don't count toward Devkit's target.

1. Install the skill where the tool reads skills, and open the fixture repo.
2. Send the body of `prompt.md` as your message.
3. Check the reply against `graders/criteria.md`.
4. Run the case again with the skill removed, for the baseline.
