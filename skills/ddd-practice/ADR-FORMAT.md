# ADR format

ADRs live in `docs/adr/` (or a context's own `docs/adr/`) with sequential numbers: `0001-slug.md`, `0002-slug.md`. For the next number, take the highest in the folder and add one. Create the folder only when the first ADR is needed.

## Template

```md
# {Short title of the decision}

{1-3 sentences: what's the context, what did we decide, and why.}
```

An ADR can be a single paragraph. The value is in recording *that* a decision was made and *why*, not in filling out sections.

## Optional sections

Only when they add real value:

- **Considered Options**: when the rejected alternatives are worth remembering.
- **Consequences**: when non-obvious downstream effects need calling out.

## When a decision changes

The code says *what* the app does and stays the source of truth for it; an ADR adds *why*. When the code moves on from an ADR, write a new ADR for the new decision, list the old approach under its Considered Options ("we did this, and dropped it, because..."), and delete the old ADR. Git keeps it. Also delete any ADR that fails the bar.

## What qualifies

The three-part bar in SKILL.md decides. Typical cases:

- **Architectural shape.** "The write model is event-sourced, the read model is projected into Postgres."
- **Integration patterns between contexts.** "Ordering and Billing communicate via domain events, not synchronous HTTP."
- **Technology choices that carry lock-in.** Database, message bus, auth provider, deployment target; not every library.
- **Boundary and scope decisions.** "Customer data is owned by the Customer context; others reference it by ID only." The explicit no's are as valuable as the yes's.
- **Deliberate deviations from the obvious path.** "Manual SQL instead of an ORM because X." These stop the next engineer from "fixing" something deliberate.
- **Constraints not visible in the code.** "Response times must be under 200ms because of the partner API contract."
- **Non-obvious rejected alternatives.** If GraphQL lost to REST for subtle reasons, record it, or someone will suggest GraphQL again.
