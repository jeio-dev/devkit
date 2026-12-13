#!/usr/bin/env bash
# Adds the goal draft the interview left behind, so a run that files the goal has a draft to delete.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
mkdir -p .devkit/drafts
cat > .devkit/drafts/organizations.md <<'DOC'
# Goal draft: organizations

## Read-back

You want users to work together under shared organizations: create one, invite teammates, give each a role, and switch between the organizations they belong to. Today every account stands alone, so teammates can't share work or control who can do what.

## Decisions

- A user can belong to several organizations.
- Roles are the fixed set owner, admin and member.

## Needs its own session

- Does each organization pay for its own plan, or does billing stay per user?
DOC
