# intent.md template

Fill every section in this order. Leave out a section marked "if any" when it would be empty. Open questions must be empty before intent.md is written, so there is no section for them.

```markdown
## Goal

<the confirmed read-back: what the user wants to be true, and why it isn't true now>

## Outcomes

- <each user-visible outcome>

## Scope

- In: <what this feature covers>
- Out: <what it deliberately doesn't, including branches the interview closed>

## Context

- <a repo fact the interview relied on> (`<file it came from>`)

## Decisions

- <decision>. Why: <one line>. [ADR](<path>) if one was written.

## Rules

- <an invariant, e.g. "An account has at most one active reset link.">
  - <an edge case the interview settled, e.g. "Requesting a new link cancels the earlier unused one.">

## Constraints

- <a limit the build must respect>

## Terms

- [<Term>](<path to GLOSSARY.md>#<term>)

## Assumptions

- <a detail Claude decided that the user can veto>

## Manual steps

- <a step only the user can do>

## Done when

- <the falsifiable done check>
```

Context, Constraints and Manual steps are "if any". Manual steps also give the issue the `manual` label.
