#!/usr/bin/env bash
# Adds a finished define-feature draft to the fixture: every round answered, nothing open.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
mkdir -p .devkit/drafts
cat > .devkit/drafts/password-reset.md <<'EOF'
# Draft: password-reset

Goal: none

## Read-back

You want users who forget their password to get back into their account on their own, by requesting a reset link by email and choosing a new password. Today they can't: there is no reset, so a forgotten password locks them out.

## Decisions

- Reset links are emailed, single-use, and expire after 30 minutes. Why: limits the damage of a leaked email.
- A used or expired link shows one "link no longer valid" page. Why: one page is simpler and reveals nothing about why the link failed.
- Requesting a new link cancels any earlier unused one. Why: only the newest email should work.
- A reset ends the account's other sessions. Why: a reset often follows a suspected break-in.
- Unknown emails get the same "check your inbox" reply as known ones. Why: the form must not reveal which emails have accounts.
- Out of scope: SMS, admin-forced resets, changing a known password. Why: email is the only contact the app holds, and the others are separate features.
- Done when: an integration test shows a second request makes the first link fail, and a reset signs out the account's other sessions.

## Assumptions

- The reset page lives at /reset.

## Terms

- Reset link: the single-use link emailed to a user so they can choose a new password; it expires 30 minutes after it is sent. Avoid: token, code, magic link.

## Open questions

None.
EOF
