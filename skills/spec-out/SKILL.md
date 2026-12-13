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

Read doc `spec`, and run Children of the feature. A **ticket of work** is a slice that can be built, tested and merged on its own, as one PR a reviewer can take in at once.

- **No `spec-gap` follow-up was named, the feature has no work tickets (tracker says what they are), it has never been built, and the spec is one ticket of work**: file nothing, say so, and point to `/build`, which takes the whole spec.
- **Otherwise** load `make-tickets` and follow it. A feature that already has work tickets, or was built whole, always goes on: a revised spec gets a ticket for its new and changed scenarios.

If the user named a `spec-gap` follow-up, make-spec revises the spec for it, and make-tickets closes it.
