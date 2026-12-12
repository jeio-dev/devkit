# GLOSSARY.md format

## Structure

```md
# {Context Name}

{One or two sentence description of what this context is and why it exists.}

## Language

**Order**:
{A one or two sentence description of the term}
_Avoid_: Purchase, transaction

**Invoice**:
A request for payment for an **Order**, sent to its **Customer** after delivery.
_Avoid_: Bill, payment request

**Customer**:
A person or organization that places an **Order**.
_Avoid_: Client, buyer, account
```

## Rules

- **Be opinionated.** When several words exist for one concept, pick the best one and list the others under `_Avoid_`.
- **Keep definitions tight.** One or two sentences. Define what it IS, not what it does.
- **Bold other glossary terms inside a definition**, such as `**Order**`, and let the sentence say how the two relate.
- **Only terms specific to this project.** General programming concepts (timeouts, error types, utility patterns) don't belong, however much the project uses them.
- **No implementation details.** The glossary is not a spec, a scratch pad or a home for implementation decisions.
- **Group terms under subheadings** when natural clusters emerge. A flat list is fine for one cohesive area.

## Several contexts

A `GLOSSARY-MAP.md` at the repo root lists the contexts, where they live, and how they relate:

```md
# Glossary Map

## Contexts

- [Ordering](./src/ordering/GLOSSARY.md): receives and tracks customer orders
- [Billing](./src/billing/GLOSSARY.md): generates invoices and processes payments

## Relationships

- **Ordering → Billing**: Ordering emits `OrderPlaced` events; Billing consumes them to generate invoices
```

- `GLOSSARY-MAP.md` exists: read it to find the contexts.
- Only a root `GLOSSARY.md`: one context.
- Neither: propose a root `GLOSSARY.md` when the first term is settled.
