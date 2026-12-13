# spec.md template

Fill every section in this order, with these headings and no others. Write "None." under Constraints or Resolved when it would be empty.

````markdown
## Test seam

<the one public interface the scenario tests run against, at module or interface level, and why it is the one>

## Scenarios

```gherkin
Feature: <the feature's title>

  Rule: <a Rule from intent.md, worded as there>

    Scenario: <unique name that says the behaviour>
      Given <a state>
      When <an action>
      Then <what a user or external system can observe>
```

## Constraints

- <a checkable limit that isn't behaviour>. Checked by: <how>.

## Resolved

- <a question asked in the mapping round>? <the user's answer>.
- <a gap the user handed over>? <the answer>. Decided by Claude at the user's request.
````

One `Rule:` block for each of intent.md's Rules. Each scenario goes under the Rule it exercises, with the Rule's edge cases as scenarios under it. A scenario that traces only to an Outcome or Done-when line and fits no Rule is a question for the user, not a new `Rule:` block. Scenario-writing rules are in bdd-practice.

Resolved lists only the questions asked in the mapping round or handed to Claude, never facts intent.md already settles.
