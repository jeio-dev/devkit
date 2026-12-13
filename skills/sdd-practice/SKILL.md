---
name: sdd-practice
description: Sets the shape and rules of a Devkit spec (spec.md) - one named test seam, Gherkin scenarios grouped under intent.md's Rules, checkable constraints and a Resolved list - and keeps the spec a record of decisions, never inventions. Loaded only by Devkit's make-spec skill, alongside bdd-practice.
user-invocable: false
---

# SDD practice

Adapts ideas from Matt Pocock's `to-spec` skill (MIT); see [NOTICE](../../NOTICE).

The spec says what the feature does and how that is checked. It never says how it is built. It holds only what intent.md doesn't: the goal, scope, terms and decisions stay in intent.md, so each fact has one home. Build the spec from [spec-template.md](spec-template.md). This skill writes nothing; make-spec shows and writes the spec.

## Test seam

The seam is the public interface the scenario tests run against. Name exactly one if you can.

- Prefer an existing seam: look at what the repo's current tests call.
- Pick the highest seam that can check the scenarios. Don't propose a lower one (a store, a mailer) or a new layer (an endpoint, a screen) when a higher existing one will do.
- Name it at module or interface level ("the auth service's public functions", "the HTTP API"), never a file path.
- Give one line on why it is the one.

The user confirms the seam, in the questions round or, when there are no questions, through the one spec approval.

## Everything traces to intent.md

Every scenario sits under the intent.md Rule it exercises; one that fits no Rule is a question for the user, not a new Rule. Every constraint traces to a line of intent.md: a constraint, outcome or done-when. The spec records decisions; it never invents one. Behaviour intent.md never states (lockout, rate limits, notifications) is not in the spec, however sensible.

A gap is a question for the user, never a guess. When the user hands a gap to you ("decide yourself", "don't ask me"), take your recommended answer, name the gap anyway, and list it under Resolved as decided by Claude at the user's request, so the one approval covers it. A decision that adds or changes a Rule also goes into intent.md, so the scenario still traces to a line.

While any question is open, the spec is neither shown as final nor written.

## What and why only

No stack, library, table, file name, code or other implementation in a scenario or constraint. A constraint is a checkable limit that isn't behaviour, and says how it is checked ("Checked by: the scenarios read sent mail from the fake mailer, so a second mail path fails them").

## Size

Size the spec to the feature: a feature with one rule gets one Rule block and a few scenarios. Don't pad sections.
