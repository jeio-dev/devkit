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

- <a question raised while mapping>? <the answer, and where it came from: the user, or "settled in intent.md, Rules">.
- <a gap the user handed over>? <the answer>. Decided by Claude at the user's request.
````

One `Rule:` block for each of intent.md's Rules, with the Rule's edge cases as scenarios under it. A scenario that traces to an outcome or done-when line instead goes under a `Rule:` worded as that line. Scenario-writing rules are in bdd-practice.
