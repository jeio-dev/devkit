# Skill mechanics

The skill-specific branch of [writing-practice](SKILL.md): what changes when the document is a skill (frontmatter, the invocation choice and router skills). Everything else is in `SKILL.md`.

## Invocation

Two choices, trading the two loads:

- A **model-invoked** skill keeps a `description`, so the agent can fire it on its own and other skills can load it. The user can still type its name. The description is the skill's top-level context pointer and stays loaded at all times: permanent context load in exchange for discovery. A model-invoked skill that is all reference is also a home for reference several skills share. Mechanics: omit `disable-model-invocation`, and write a model-facing description, in the third person, that carries the trigger branches (the pointer rules in `SKILL.md` apply in full).
- A **user-invoked** skill only fires when the user types its name; no other skill can load it. Zero context load, but it spends cognitive load: the user must remember it exists. Mechanics: set `disable-model-invocation: true`; the `description` becomes a one-line summary for the user, with no trigger list.

Pick model-invocation only when the agent must reach the skill on its own, or another skill must. If it only ever fires by hand, make it user-invoked.

Reference that two user-invoked skills both need can live in neither: neither can load the other. Put it in a plain file outside the skill system, which any skill can point at.

## Frontmatter

- `name`: at most 64 characters, lowercase letters, numbers and hyphens, without the words `anthropic` or `claude`.
- `description`: at most 1,024 characters, no XML tags; says what the skill does and when to use it.

## Splitting by invocation

Split off a model-invoked skill when a distinct leading word should trigger it on its own (a word you actually use in your prompts), or another skill must load it. The new description is permanent context load, so that independent reach has to be worth it.

## Router skills

When user-invoked skills multiply past what the user can remember, a **router skill** cures it: one user-invoked skill that names the others and when to reach for each, so there is one name to remember instead of many. It can only hint, never fire them.
