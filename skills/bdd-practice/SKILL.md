---
name: bdd-practice
description: Finds a feature's examples and writes its scenarios - example mapping per Rule, with error and edge cases, unanswered questions turned into numbered questions with recommended answers, then Gherkin scenarios in glossary terms that check only observable behaviour. Loaded only by Devkit's make-spec skill, alongside sdd-practice.
user-invocable: false
---

# BDD practice

Uses Example Mapping and Cucumber's guidance on writing Gherkin. This skill writes nothing; make-spec shows and writes the spec.

## Example mapping

Take each Rule in intent.md and find 2 or 3 concrete examples for it. Include its error and edge cases, taken from the edge cases under the Rule, not only the happy path. Write each as a draft scenario name, unique and in glossary terms.

An example that intent.md doesn't settle is a question nobody has answered (a red card). Never guess it. Number each such question, give it a recommended answer and one line on what the answer changes in the spec, and mark the examples that wait on it ("waits on Q1"). Don't ask what intent.md or the repo already settles, or the wording of a message or email: decide it.

A question about what a word means (is a cancelled link an expired one?) is a DDD question: make-spec loads ddd-practice for it.

## Scenarios

- **One behaviour each**, in 3 to 5 steps.
- **Glossary terms only.** Never a term from an `_Avoid_` list, even if the user used it: say "reset link" for the user's "token".
- **Unique names** within the spec, each saying the behaviour. build names one test after each scenario.
- **Then checks only what a user or external system can observe**: a reply, an email sent, whether sign-in works. Never a database row, a method call or other internal state.
- **Declarative, not a UI script**: no clicks, no typing into fields, no page navigation. Test: would this wording change if the implementation did? If so, reword it.
- **Scenario Outline only when examples differ only in data.** Otherwise write separate scenarios.

Gherkin is the format, not a requirement to run Cucumber.
