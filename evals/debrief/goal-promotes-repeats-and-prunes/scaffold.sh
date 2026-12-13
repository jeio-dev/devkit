#!/usr/bin/env bash
# Adds a closed goal, account-recovery, whose three features are done and each carry a `debrief: feature` record, and an AGENTS.md with stale and duplicated lines. Needs Bash for git.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
cat > CODING_STANDARDS.md <<'DOC'
# Coding standards

- No console calls in `src/`. The app has no logger yet, so log nothing.
- Reply and error messages are exported constants, not strings repeated inline.
DOC
python3 - <<'PY'
p = "AGENTS.md"
s = open(p).read()
extra = """## Notes

- Run `npm run lint` before you commit.
- See `docs/architecture.md` for the module map.
- Mail goes through `src/mail/send.ts`.
- Send email through the `Mailer` in `src/mail/send.ts`, never directly.
- Never leave `console.log` calls in `src/`.
- The login bench is `npm run bench:login -- --cost N`.

"""
s = s.replace("## Devkit", extra + "## Devkit")
open(p, "w").write(s)
PY
g=.devkit/account-recovery
mkdir -p $g/001-sign-up $g/002-password-reset $g/003-session-list
cat > $g/goal.md <<'DOC'
---
title: Account recovery
status: done
labels: [goal]
---
## Goal

Users who lose access to their account get back in on their own.

## Decisions

- Recovery is by email only. Why: it is the only contact the app holds.

## Features

- 001-sign-up (done)
- 002-password-reset (done)
- 003-session-list (done)

## Not yet split

None.

## Comments
DOC
feature() { # feature <dir> <title> <record>
  cat > "$g/$1/intent.md" <<DOC
---
title: $2
status: done
labels: [feature]
---
## Goal

$2.

## Comments

$(date +%F) $3
DOC
}
feature 001-sign-up "Sign-up" "debrief: feature

1. A console.log slipped into src/auth/accounts.ts and was flagged in inspect rounds 1 and 2. Moment: ticket 001, inspect round 1 finding 2. Route: CODING_STANDARDS.md. Status: applied.
2. Two scenarios were named differently in the spec and the tests. Moment: ticket 002, inspect round 1 finding 1. Route: none. Status: recorded only, seen once."
feature 002-password-reset "Password reset" "debrief: feature

1. A console.log slipped into src/auth/reset.ts and was flagged in three inspect rounds, though CODING_STANDARDS.md forbids it. Moment: ticket 001, inspect rounds 1 to 3, follow-up 003. Route: none. Status: recorded only, the written standard did not stop it."
feature 003-session-list "Session list" "debrief: feature

No lessons."
git init -q -b main
git config user.email eval@example.com
git config user.name eval
git add -A
git commit -qm "Start from the fixture"
git commit -q --allow-empty -m "Merge sign-up"
git commit -q --allow-empty -m "Merge password-reset"
git commit -q --allow-empty -m "Merge session-list"
