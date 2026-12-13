---
name: spec-out
description: Runs make-spec for a feature, then make-tickets, which files tickets only when the spec holds more than one ticket of work. Use after define-feature, when the user wants the spec written and split into tickets in one go, or to re-enter a feature after a spec-gap follow-up.
---

# Spec out

An entry point. It adds no steps of its own. Load `tracker` for every tracker operation.

## 1. Spec

Load `make-spec` and follow it through its approval. If make-spec has already written the spec in this conversation, don't run it again.

Stop here when make-spec stops (no intent filed, or an answer that changes the feature's outcome) or the user doesn't approve the spec. Say so, and go no further: make-tickets never runs without a written spec.

## 2. Tickets

Load `make-tickets` and follow it. It reads the code too, so it alone decides whether the spec is one ticket of work (file nothing, point to `/build`) or needs a split, a prefactor or a ticket for a revised spec's new and changed scenarios.

If the user named a `spec-gap` follow-up, make-spec revises the spec for it, and make-tickets closes it.
