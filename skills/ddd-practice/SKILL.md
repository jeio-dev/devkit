---
name: ddd-practice
description: Sharpens the domain model during a Devkit interview, spec or debrief - challenges terms against GLOSSARY.md, asks meaning and naming questions in the calling skill's rounds, turns invariants an aggregate guards into Rules, and proposes glossary and ADR changes for the calling skill's approval step. Loaded only by Devkit's define-goal and define-feature skills, alongside interview-practice, by make-spec, and by debrief for a glossary lesson.
user-invocable: false
---

# DDD practice

Ported from Matt Pocock's `domain-modeling` skill (MIT); see [NOTICE](../../NOTICE).

Build and sharpen the project's domain model while the calling skill runs its rounds: interview-practice's in define-goal and define-feature, the mapping round in make-spec. This skill adds questions to the calling skill's rounds and items to its results; it writes nothing itself.

## Where the model lives

Most repos have a single [bounded context](https://martinfowler.com/bliki/BoundedContext.html), in the DDD sense: one `GLOSSARY.md` at the root and ADRs in `docs/adr/`.

If `GLOSSARY-MAP.md` exists at the root, the repo has several contexts. The map points to each context's own `GLOSSARY.md` (and its own `docs/adr/` for context-specific decisions; system-wide ones stay in the root `docs/adr/`). Infer which context the work touches; if that's unclear, ask it in a round.

Before the first round, read whichever of these exist. They are facts: don't ask the user what they say.

Create files lazily: propose a `GLOSSARY.md` only when the first term is settled, and `docs/adr/` only when the first ADR is needed.

## In the rounds

Questions about meaning and naming are numbered in the calling skill's rounds, with its other questions, each with a recommended answer. In an interview they follow interview-practice's frontier rule. There is no separate glossary pass. Examples:

- "Is a used link the same as an expired one, or two different states?"
- "What do we call the thing we email: a **reset link**, not a token or a code?"

Raise them when:

- **A term conflicts with the glossary.** "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"
- **A term is vague or overloaded.** Propose a precise canonical term. "You're saying 'account': do you mean the Customer or the User?"
- **Boundaries between concepts are fuzzy.** Invent a concrete scenario that probes the edge and forces a precise answer.
- **The code disagrees.** When the user states how something works, check the code. If it contradicts them, say so: "Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"

## Invariants become Rules

When a decision means an aggregate must always hold something true, state it as a Rule: "An account has at most one active reset link." List the edge cases the interview settled under it ("requesting a new link cancels the earlier unused one"). Rules go to the calling skill for intent.md.

## ADRs

Propose an ADR only when all three are true:

1. **Hard to reverse**: changing your mind later costs something real.
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons.

If any is missing, skip it: the decision stays a line in intent.md.

## At the end

Glossary and ADR changes are not written as terms settle. When the calling skill's rounds end, hand it:

- **Terms**: each settled term with its definition and _Avoid_ list.
- **Rules**: each invariant with its edge cases.
- **Proposed changes**: the exact `GLOSSARY.md` (or `GLOSSARY-MAP.md`) additions and edits, and any ADR, in full.

The calling skill shows them at its approval step and writes them only after the user approves. Formats: [GLOSSARY-FORMAT.md](GLOSSARY-FORMAT.md) and [ADR-FORMAT.md](ADR-FORMAT.md).
