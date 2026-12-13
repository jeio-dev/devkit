# goal.md template

Fill every section in this order. The goal doc is the goal issue's whole body. Write `None.` under a section that would be empty, so a reader can tell it was checked. Open questions must be empty before goal.md is written, so there is no section for them: a question that needs its own session is a pending decision, not an open question.

```markdown
## Goal

<the confirmed read-back: what the user wants to be true, and why it isn't true now>

## Decisions

- <a settled decision>. Why: <one line>. [ADR](<path>) if one was written.
- Pending: <decision ticket id>: <the question>. Blocks: <feature ids and Not yet split lines>.

## Features

- <feature id>: <one line on what ships>. Blocked by: <decision or feature ids>.
  - Open: <a question that touches only this feature, passed down to define-feature>

## Not yet split

- <a part nobody can shape yet>. Waiting on: <decision ticket id>.

## Terms

- [<Term>](<path to GLOSSARY.md>#<term>)

## Assumptions

- <a detail Claude decided that the user can veto>

## Done when

- <the falsifiable done check for the whole goal>
```

A pending decision becomes a settled one when define-goal's re-run replaces its `Pending:` line with the answer and a Why. Leave out `Blocked by:` for a feature nothing blocks. Terms and Assumptions are `None.` when there are none.
