# AGENTS.md

This repo is for writing an Agent Skill.

## Authoring guide

Follow `docs/skill-authoring-best-practices.md` (Anthropic's official guide, fetched 2026-12-12) when writing or editing the skill. Key rules:

- Keep `SKILL.md` concise: only add what Claude doesn't already know. Aim for under 500 lines; move detail into separate files.
- Frontmatter: `name` (lowercase letters, numbers, hyphens; max 64 chars; no XML tags or reserved words) and `description` (max 1024 chars, no XML tags, third person, says what it does *and* when to use it).
- Keep references one level deep from `SKILL.md`; give long reference files a table of contents.
- Use forward slashes in paths, consistent terminology, and no time-sensitive information.
- Write evaluations before extensive docs; test with every model the skill targets.
- Check the "Checklist for effective Skills" at the end of the guide before calling the skill done.
