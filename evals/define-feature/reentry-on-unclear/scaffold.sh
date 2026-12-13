#!/usr/bin/env bash
# Adds a filed password-reset feature and an `unclear` follow-up ticket to the fixture's local tracker.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
mkdir -p .devkit/password-reset/tickets
cat > .devkit/password-reset/intent.md <<'EOF'
---
title: Password reset
status: in-progress
labels: [feature]
---
## Goal

Users who forget their password get back into their account on their own, by requesting a reset link by email and choosing a new password. Today there is no reset, so a forgotten password locks them out.

## Outcomes

- A user who forgot their password can set a new one from an emailed link.

## Scope

- In: requesting a link, the reset page, ending sessions.
- Out: SMS, admin-forced resets, changing a known password.

## Decisions

- Reset links are single-use, sent by email only, and expire after 30 minutes. Why: limits the damage of a leaked email.
- A reset ends the account's other sessions. Why: a reset often follows a suspected break-in.

## Rules

- An account has at most one active reset link.
  - Requesting a new link cancels the earlier unused one.

## Terms

- [Reset link](../../GLOSSARY.md#reset-link)

## Assumptions

- The reset page lives at /reset.

## Done when

- An integration test shows a second request makes the first link fail, and a reset signs out the account's other sessions.
EOF
cat > .devkit/password-reset/tickets/003-reset-while-signed-in.md <<'EOF'
---
title: Does a reset end the session it was made from?
status: open
labels: [ticket, unclear]
---
While building "a reset ends the account's other sessions", it wasn't clear what happens when a user who is still signed in on this browser opens a reset link and sets a new password. Does the session in this browser count as "other" and end too, or does it stay signed in?

## Comments
EOF
