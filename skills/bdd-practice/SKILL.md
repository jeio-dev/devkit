---
name: bdd-practice
description: Finds a feature's examples and writes its scenarios - example mapping per Rule, with error and edge cases, unanswered questions turned into numbered questions with recommended answers, then Gherkin scenarios in glossary terms that check only observable behaviour. Loaded only by Devkit's make-spec skill, alongside sdd-practice.
user-invocable: false
---

# BDD practice

Uses Example Mapping and Cucumber's guidance on writing Gherkin. This skill writes nothing; make-spec shows and writes the spec.

## Example mapping

Take each Rule in intent.md and write one concrete example per case intent.md gives for it: its happy path, plus each error and edge case it lists. A case intent.md doesn't settle is a question, not an example. Write each example as a draft scenario name, unique and in glossary terms.

An example that intent.md doesn't settle is a question nobody has answered (a red card). Never guess it. Number each such question, give it a recommended answer and one line on what the answer changes in the spec, and mark the examples that wait on it ("waits on Q1"). Don't ask what intent.md already settles. The repo settles facts (what exists, what the code does now), never what new behaviour should do. Don't ask the wording of a message or email either: decide it.

A question about what a word means (is a cancelled link an expired one?) is a DDD question: make-spec loads ddd-practice for it.

## Scenarios

- **One behaviour each**, in 3 to 5 steps.
- **Glossary terms only.** Never a term from an `_Avoid_` list, even if the user used it: say "reset link" for the user's "token".
- **Unique names** within the spec, each saying the behaviour. build names one test after each scenario.
- **Then checks only what a user or external system can observe**: a reply, an email sent, whether sign-in works. Never a database row, a method call or other internal state.
- **Declarative, not a UI script**: no clicks, no typing into fields, no page navigation. Test: would this wording change if the implementation did? If so, reword it.
- **Scenario Outline only when examples differ only in data.** Otherwise write separate scenarios.

Gherkin is the format, not a requirement to run Cucumber.
