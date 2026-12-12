# AGENTS.md

This repo is for writing an Agent Skill.

## Reference docs

- `docs/skill-authoring-best-practices.md`: Anthropic's official authoring guide, fetched 2026-12-12.
- `docs/agent-skills-overview.md`: Anthropic's Agent Skills overview, fetched 2026-12-12. See its "Skill structure" section for the required `SKILL.md` format and field rules, and "Limitations and constraints" for what each surface allows at runtime.

## Skill structure

From the overview's "Skill structure" section:

- Every skill is a directory containing a `SKILL.md` with YAML frontmatter, then a Markdown body (instructions, examples).
- Required fields: `name` and `description`.
  - `name`: max 64 chars; only lowercase letters, numbers and hyphens; no XML tags; must not contain the reserved words `anthropic` or `claude`.
  - `description`: non-empty; max 1,024 chars; no XML tags; says what the skill does *and* when Claude should use it.
- Optional bundled files (extra `.md` guides, `scripts/`, templates, other resources) sit beside `SKILL.md` and load only when referenced. Scripts run through bash, so only their output enters context.

## Authoring guide

Follow `docs/skill-authoring-best-practices.md` when writing or editing the skill. Key rules:

- Keep `SKILL.md` concise: only add what Claude doesn't already know. Aim for under 500 lines; move detail into separate files.
- Write the `description` in third person.
- Keep references one level deep from `SKILL.md`; give long reference files a table of contents.
- Use forward slashes in paths, consistent terminology, and no time-sensitive information.
- Write evaluations before extensive docs; test with every model the skill targets.
- Check the "Checklist for effective Skills" at the end of the guide before calling the skill done.
