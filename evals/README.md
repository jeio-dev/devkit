# Evals

Each case is a folder with `prompt.md` (the user's message, plus run limits in the frontmatter) and `graders/criteria.md` (what a passing reply does). This is the layout `claude plugin eval` reads.

- `read-back/`: cases for `read-back`, reached through define-feature.
- `interview-practice/`: cases for `interview-practice`, reached through define-feature.
- `ddd-practice/`: cases for `ddd-practice`, reached through define-feature.
- `define-feature/`: cases for `define-feature`. `resume-from-draft` and `reentry-on-unclear` add files to the fixture with a `scaffold.sh`, so run them with `--scaffold`.
- `define-goal/`: cases for `define-goal`.
- `devkit-setup/`: cases for `devkit-setup`. These don't use the fixture: each case's `scaffold.sh` builds a small git repo in the state the case needs, so run them with `--scaffold --allow-tools Bash Write Edit`.

## One prompt per case

The runner sends one user message per case. An interview runs over several turns, so cases that test a later turn write the conversation so far into the prompt, then ask Claude to continue. Each case tests one reply.

## Fixture

Most cases run inside `fixtures/password-reset/`, a small sample app shared by every Devkit skill's evals. It has email and password sign-up and sign-in, and no password reset. Cases rely on these facts about it:

- Tests use vitest with in-memory stores: `npm test`.
- Mail goes through `src/mail/send.ts`.
- Users and sessions are stored in Postgres through Prisma (`prisma/schema.prisma`).
- Passwords are hashed with bcryptjs at cost 10 (`src/auth/password.ts`). `npm run bench:login -- --cost N` times the check.
- Devkit is installed with the local tracker: `.devkit/config.yml`, `.devkit/tracker.md`, a Devkit block in `AGENTS.md`, and `.devkit/drafts/` in `.gitignore`. No feature is filed yet.

Change the fixture only together with the cases that depend on it. Run `npm install` in it before the first run.

Move the fixture's `node_modules` out of `evals/` before any run: the runner refuses every case while it is there, because npm's hard-linked `.bin` files count as one file reachable by two names.

Copy the fixture outside this repo for each run. Run in place, it would also load Devkit's own `CLAUDE.md` and `AGENTS.md` from the folders above it, and that would skew the results. Wiring that copy into `claude plugin eval` is still to do.

## Run in Claude Code

Devkit targets Claude Code, so this is the run that counts. Run each case on Haiku, Sonnet and Opus. The runner also runs every case without the skill, as a baseline, and reports the difference.

```bash
claude plugin eval <path-to-devkit> --eval-dir evals --model haiku --no-publish
```

`--no-publish` keeps the HTML report local. Cases that grant Bash refuse to run while `~/.docker` holds a symlink (Docker Desktop on WSL puts one under `contexts`). Without it, the report is published to claude.ai. `interview-practice/experiments-settle-forks` needs Bash: add `--allow-tools Bash`.

## Run by hand in another tool (such as Antigravity)

This is a portability check only. Results don't count toward Devkit's target.

1. Install the skill where the tool reads skills, and open the fixture repo.
2. Send the body of `prompt.md` as your message.
3. Check the reply against `graders/criteria.md`.
4. Run the case again with the skill removed, for the baseline.
