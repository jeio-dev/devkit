#!/usr/bin/env bash
# Adds a define-feature draft to the fixture, as if an earlier session stopped after round 2.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
mkdir -p .devkit/drafts
cat > .devkit/drafts/password-reset.md <<'EOF'
# Draft: password-reset

Goal: none

## Read-back

You want users who forget their password to get back into their account on their own, by requesting a reset link by email and choosing a new password. Today they can't: there is no reset, so a forgotten password locks them out.

## Decisions

- Reset links are single-use.
- Reset links are sent by email only.
- Reset links expire after 30 minutes.
- A used or expired link shows one "link no longer valid" page with a button to request a new link.

## Assumptions

- The reset page lives at /reset.

## Terms

- Reset link: the single-use link emailed to reset a password. Avoid: token, code.

## Open questions

- Does a reset end the account's other sessions?
- What does a request for an unknown email get back?
EOF
