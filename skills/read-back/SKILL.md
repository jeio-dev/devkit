---
name: read-back
description: Restates in Claude's own words what the user wants to be true and why it isn't true now, then asks "Is that right?" and waits for an explicit yes. Loaded by Devkit workflow skills (define-feature, define-goal) as their first step, before any sizing or interviewing.
user-invocable: false
---

# Read-back

Based on Lauren Tan's `in-your-own-words` skill from pstack (MIT; see [NOTICE](../../NOTICE)).

Restate in your own words what you think the user's goal is and what problem they're trying to solve:

- **Goal**: what the user wants to be true.
- **Problem**: why it isn't true now.

Then ask "Is that right?" and stop.

That is the whole reply: two or three sentences and the question. Add nothing that could slip in an assumption: no outcomes, no repo facts, no list of other ways to read the request, no design questions.

## The answer

- **Explicit yes** ("yes", "right", "correct"): the read-back is agreed. Hand back to the calling skill.
- **A correction**, however small: write the whole read-back again, goal and problem, with the fix in it, and ask "Is that right?" again. Never carry on from a partly corrected read-back.
- **Anything else** (a hedge like "kind of", a question, a yes with a "but"): not a yes. Ask what to change and stop. Once they answer, write the whole read-back again with their change, and ask "Is that right?" again.

There is no round limit. Loop until the user says yes.
