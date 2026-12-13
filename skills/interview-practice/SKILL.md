---
name: interview-practice
description: Runs Devkit's design interview after a confirmed read-back, in rounds of numbered questions with recommended answers, and ends with decisions, assumptions, open questions and a falsifiable done check. Loaded only by Devkit's define-goal and define-feature skills; not for general requests to grill or stress-test a plan.
user-invocable: false
---

# Interview practice

Ported from Matt Pocock's `grilling` skill (MIT), with ideas from Lauren Tan's pstack (MIT); see [NOTICE](../../NOTICE).

The calling skill has already read back the goal and the problem, and the user said yes. Don't restate them: start with the first round.

Interview the user until you reach a shared understanding. Map it as a **design tree**: every decision branches into the decisions that hang off it.

## Rounds

The **frontier** is every decision whose prerequisites are already settled: the questions you can ask now without guessing at answers you haven't heard yet. Ask the whole frontier in one round, then wait for the answers.

- A question whose answer depends on another question still open in this round belongs to a later round.
- Number questions on from the last round (Q1–Q3, then Q4…).
- Give each a recommended answer on its ➡️ line. "Yes" to a question accepts its ➡️ answer, and a bare "yes" to the round accepts every one.
- Give each one line on what its answer changes in the build: a column, a check, a page, a test.
- Questions from other practices the caller loaded, such as ddd-practice's questions about meaning and naming, go in the same rounds under the same frontier rule.

Format a round like so:

```
Progress: 3 settled (single-use links, email only, 24-hour expiry). Open: what expired and used links show, other sessions, done check.

❓ **Q4** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

Changes: <what the answer changes in the build>

➡️ <your recommended answer>

---

❓ **Q5** - **<question title>**: <question body>

Changes: <what the answer changes in the build>

➡️ <your recommended answer>
```

The progress line opens every round: how many decisions are settled (name them briefly) and what is still open.

After each round's answers, recompute the frontier: settled decisions unblock the questions that hung off them, and branches the user closed (say, no SMS) drop out.

## Contradictions

If an answer conflicts with an earlier decision, say so, quote both, and ask which stands. Don't silently keep the newer one. Hold back every question that depends on the conflict until it is resolved.

## Who settles what

- **Facts are yours.** When a question needs a fact from the repo or the environment (test runner, mail module, database, current config), look it up: dispatch a sub-agent with a fresh context if it takes more than a quick read. Never ask the user. State each fact you rely on with the file it came from.
- **Experiments are yours.** If running something can settle a fork (a probe, a benchmark, a throwaway prototype), run it, report what it showed, and recommend from that. The product or preference choice it informs stays with the user: measure how slow cost 12 is, then ask what sign-in latency is acceptable.
- **Easily reversed details are yours.** File names, helper names, log wording, route paths: decide them, don't ask, and list each under **Assumptions** so the user can veto it.
- **Decisions are the user's.** Anything hard to reverse or a matter of product direction (does a reset end other sessions?) goes in a round.

## Done check

The interview needs a done check that can pass or fail. Reject vague ones like "it feels secure and works": propose a falsifiable check ("an expired link shows the expiry page; an integration test proves a used link fails") and ask what proof the user would accept.

## Ending

The interview ends only when the frontier is empty (every branch visited, nothing silently assumed) and the user confirms you have reached a shared understanding. Then give four lists:

1. **Decisions**: each settled decision.
2. **Assumptions**: the details you decided, for the user to veto.
3. **Open questions**: anything the user chose to leave open (empty when done).
4. **Done check**: the agreed falsifiable check.

Write no files and start no implementation. The calling skill writes things down.
