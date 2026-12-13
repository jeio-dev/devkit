#!/usr/bin/env bash
# Adds a goal draft, as define-feature leaves it when the work won't fit one session.
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
mkdir -p .devkit/drafts
cat > .devkit/drafts/organizations.md <<'DOC'
# Goal draft: organizations

## Read-back

You want users to work together under shared organizations: create one, invite teammates, give each a role, and switch between the organizations they belong to. Today every account stands alone, so teammates can't share work or control who can do what.

## Outcomes

- A user creates an organization.
- A user invites teammates to an organization.
- An organization gives each member a role that limits what they can do.
- A user who belongs to several organizations switches between them.
DOC
