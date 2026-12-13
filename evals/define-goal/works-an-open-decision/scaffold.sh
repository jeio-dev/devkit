#!/usr/bin/env bash
# Adds (as rerun-after-a-decision-is-settled does) a filed goal, organizations, with a pending decision ticket (billing), one feature already defined (001) and one not yet defined and blocked by the decision (002).
set -euo pipefail
"$(dirname "$0")/../../fixtures/use-password-reset.sh"
g=.devkit/organizations
mkdir -p $g/decisions $g/001-create-and-switch-organizations $g/002-invite-teammates
cat > $g/goal.md <<'DOC'
---
title: Organizations
status: open
labels: [goal]
---
## Goal

Users work together under shared organizations: create one, invite teammates, give each a role, and switch between the organizations they belong to. Today every account stands alone.

## Decisions

- A user can belong to several organizations. Why: teammates and contractors work in more than one.
- Roles are the fixed set owner, admin and member. Why: custom roles can wait.
- Pending: decisions/001-billing-model: does each organization pay for its own plan, or does billing stay per user? Blocks: 002-invite-teammates and Seats and billing.

## Features

- 001-create-and-switch-organizations: a user creates an organization and switches between those they belong to.
- 002-invite-teammates: an owner or admin invites a teammate, who joins with a role. Blocked by: decisions/001-billing-model.
  - Open: what does the invite email say?

## Not yet split

- Seats and billing: waiting on decisions/001-billing-model.

## Terms

None.

## Assumptions

None.

## Done when

- An owner can invite a teammate, who joins as a member and can switch between their two organizations.

## Comments
DOC
cat > $g/decisions/001-billing-model.md <<'DOC'
---
title: Does each organization pay for its own plan, or does billing stay per user?
status: open
labels: [goal:decision]
---
Needs its own session: it waits on finance. Blocks 002-invite-teammates and the seats-and-billing work. Close it once the answer is recorded under Decisions in the goal doc.

## Comments
DOC
cat > $g/001-create-and-switch-organizations/intent.md <<'DOC'
---
title: Create and switch organizations
status: in-progress
labels: [feature]
---
## Goal

A user creates an organization and switches between those they belong to.

## Outcomes

- A user creates an organization.
- A user switches between organizations.

## Done when

- A user in two organizations can switch between them and see each one's name.

## Comments
DOC
cat > $g/002-invite-teammates/intent.md <<'DOC'
---
title: Invite teammates
status: open
labels: [feature]
blocked_by: [organizations/decisions/001-billing-model]
---
## Goal

Not defined yet: run define-feature. An owner or admin invites a teammate, who joins with a role.

Open questions for define-feature:

- What does the invite email say?

## Comments
DOC
