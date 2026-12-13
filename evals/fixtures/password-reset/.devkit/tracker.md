<!-- devkit tracker template: local, version 3 -->
# Tracker: local files

Every issue is a Markdown file under `.devkit/`, one folder per goal and per feature:

```
.devkit/
  ideas/NNN-slug.md
  <goal-slug>/
    goal.md                  # the goal issue and its goal doc
    decisions/NNN-slug.md
    NNN-<feature-slug>/       # a feature under the goal
      intent.md              # the feature issue and its intent doc
      spec.md
      tickets/NNN-slug.md
  <feature-slug>/            # a feature with no goal
    intent.md
    spec.md
    tickets/NNN-slug.md
```

`NNN` counts from `001` within its folder. An issue's id is its path under `.devkit/` without `.md`; a goal or feature is its folder, e.g. `account-recovery/001-password-reset`. Within the same folder the bare `NNN` is enough.

## Contents

- Issue file
- Operations
- Docs
- Next ready

## Issue file

`goal.md`, `intent.md`, decisions, tickets and ideas all start with this frontmatter. `spec.md` has none.

```markdown
---
title: Send password reset email
status: open           # open | in-progress | done | dropped
labels: [ticket]
blocked_by: [001]      # ids; omit when there are none
pr:                    # the branch, once there is one
---
Body: the issue's text, sections as the filing skill writes them.

## Comments
```

## Operations

| Operation | How |
|---|---|
| Create | Goal: `.devkit/<slug>/goal.md`. Feature: `.devkit/<slug>/intent.md`, or `<goal>/NNN-<slug>/intent.md` under a goal. Decision: `<goal>/decisions/NNN-slug.md`. Ticket: `<feature>/tickets/NNN-slug.md`. Idea: `.devkit/ideas/NNN-slug.md`. `NNN` is the highest in that folder plus one. Write `status: open`, its kind in `labels`, and `blocked_by` as needed, then the body, ending with a `## Comments` line. |
| Read | Read the file: `goal.md` or `intent.md` for a goal or feature. The user may give a path, an id or a bare number. |
| Set parent | Move the file or folder into the parent's folder with the next `NNN`, then update every `blocked_by` that names its old id. |
| Block | Add the blocker's id to `blocked_by:`. |
| Open blockers | The ids in `blocked_by` whose files are not `status: done` or `status: dropped`. |
| Parent | Ticket: the feature folder above `tickets/`. Decision: the goal folder above `decisions/`. Feature under a goal: the goal's folder. |
| Children | Goal: `decisions/*.md` and `NNN-*/intent.md` in its folder. Feature: `tickets/*.md`. |
| List open | `grep -rl --include='*.md' '^status: open$' .devkit/`, then filter on `labels`. |
| List in progress | `grep -rl --include='*.md' '^status: in-progress$' .devkit/` |
| Start | Set `status: in-progress`. |
| Label | Edit `labels:`. |
| Comment | Append at the end of the file, under `## Comments`, starting with the date. Add the `## Comments` line first if it is missing. |
| Link PR | Set `pr:` to the branch. Local mode has no pull requests. |
| Find PR | The branch: the `pr:` of the issue, or the current branch. It is never a draft. |
| Check out | `git switch <branch>` |
| Diff | `git diff <default_branch>...<branch>`, with `default_branch` from `.devkit/config.yml`. |
| Draft, Ready | Nothing to do. An open `blocks-merge` follow-up alone keeps the branch from merging. |
| Merge | `git switch <default_branch>`, then `git merge --no-ff --no-edit <branch>`. |
| Close | Set `status: done`. |
| Drop | Set `status: dropped` and add a comment saying why. |
| Newly unblocked | After closing an issue: `grep -rl --include='*.md' 'blocked_by:' .devkit/`, keep the files whose `blocked_by` names it (by full id, or bare `NNN` in the same folder), then report each open one with no open blockers left. |

## Docs

| Doc | Lives in |
|---|---|
| `goal` | The body of `goal.md`, below its frontmatter |
| `intent` | The body of `intent.md`, below its frontmatter |
| `spec` | `spec.md` in the feature's folder |

The `goal` and `intent` docs run from below the frontmatter up to the `## Comments` line. Read doc reads that part. Write doc replaces only that part, and keeps the frontmatter, the `## Comments` line and everything after it.

## Next ready

Among the children of the parent: those with `status: open` and no open blockers. Take the lowest `NNN`. If none qualifies, list the open children and their blockers.
