---
name: tdd-practice
description: Runs Canon TDD for the scenarios of one Devkit ticket - writes a test list, gives each scenario one acceptance test named after it at the spec's test seam, then turns one list item at a time into red, green and refactor, with rules against weakening assertions. Loaded only by Devkit's build and review-fix skills; not for general requests to work test-first.
user-invocable: false
---

# TDD practice

Ported from Matt Pocock's `tdd` skill (MIT); see [NOTICE](../../NOTICE). The loop is Kent Beck's Canon TDD.

The calling skill gives you the scenarios to cover and the test seam, and owns the order of steps around the loop (branches, commits, the full test run). This skill owns how the code and tests get written.

Read `GLOSSARY.md` if it exists, so test names and vocabulary use its terms. Respect ADRs in the area you touch.

## Test list

Before the first test, write the list in your reply and keep it current, ticking items off as they pass:

1. The scenarios you were given, in order. Each is one item. A scenario that already has a passing test named after it is ticked.
2. Edge cases and ways the change could break existing behaviour, added as you find them.

A new idea goes on the list, never into the cycle in hand.

## The loop

Take one item and run one cycle:

1. **Red.** Turn that item, and only it, into a test. Run it. It must fail for the right reason: the behaviour is missing, not a typo, a bad import or broken setup. Say why it fails.
2. **Green.** Write the smallest code that passes it and every earlier test. Run them all.
3. **Refactor.** Only on green, with behaviour unchanged: names, duplication, structure. Run the tests after each step, and undo a step that turns one red.
4. Tick the item. Take the next. Stop when the list is empty.

Work in vertical slices: one test, then the code for it, then the next. Never write all the tests and then all the code: bulk tests check imagined behaviour, and go blind to real changes.

A test that passes the first time it runs is suspect. Break the code it checks (return a wrong value, delete the line), watch it fail, then restore the code.

## Two levels

- **Acceptance test**: each scenario gets exactly one, at the test seam the caller names. The seam is already agreed: don't ask the user to confirm it. The test's title is the scenario's name, exactly, so build's scenario-to-test table can match them; group it under the spec's Rule if the framework nests. The test follows the scenario: Given sets up through the seam, When calls it, Then checks what the scenario says.
- **Unit tests** sit beneath it. When a scenario needs more than one small step, run the same loop on the pieces and on the edge cases from the list. They are working scaffolding: keep those that pin an edge case, and delete one only on green, when another test covers its behaviour.

The scenario's acceptance test stays red while its inner cycles run: it is the one test allowed to be red, and every other test stays green.

## Rules

- **Never edit, weaken, skip or delete an assertion to get green.** Fix the code. If the test itself is wrong against the spec, that is a spec question: stop, say what the test expects and what the spec says, and write no more code for it.
- **Never copy actual output into the expected value.** Expected values come from the spec or a worked example you can check by hand.
- **No tautological tests**: an assertion that recomputes the answer the way the code does passes by construction.
- **Test behaviour through public interfaces**, never internals: a test should survive a refactor. See [tests.md](tests.md).
- **Mock only at system boundaries**, and prefer a fake you can read from to a mock you assert calls on. See [mocking.md](mocking.md).
