---
name: spec-out
description: Runs make-spec for a feature, then make-tickets only when the spec holds more than one ticket of work. Use after define-feature, when the user wants the spec written and split into tickets in one go, or to re-enter a feature after a spec-gap follow-up.
---

# Spec out

An entry point. It adds no steps of its own beyond the choice at step 2. Load `tracker` for every tracker operation.

## 1. Spec

Load `make-spec` and follow it through its approval. If make-spec has already written the spec in this conversation, don't run it again.

Stop here when make-spec stops (no intent filed, or an answer that changes the feature's outcome) or the user doesn't approve the spec. Say so, and go no further: make-tickets never runs without a written spec.

## 2. Tickets

Read doc `spec`, and run Children of the feature.

- **The feature has no tickets, and the spec is one ticket of work** (make-tickets says what that is): file nothing, say so, and point to `/build`, which takes the whole spec.
- **Otherwise** load `make-tickets` and follow it. A feature that already has tickets always goes on: a revised spec gets tickets for its new scenarios.

If the user named a `spec-gap` follow-up, make-spec revises the spec for it, and make-tickets closes it once the new tickets are filed.
