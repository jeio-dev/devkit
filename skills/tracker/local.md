# Tracker: local files

Every issue is one Markdown file in `.devkit/tickets/`, named `NNNN-slug.md`. Labels use the names in [github.md](github.md)'s Labels table.

## Issue file

```markdown
---
id: 0007
title: Send password reset email
status: open           # open | in-progress | done | dropped
labels: [ticket]
parent: 0003           # omit when there is none
blocked_by: [0006]     # omit when there are none
pr:                    # PR URL or branch, once there is one
---
Body: the issue's text, sections as the filing skill writes them.

## Comments
```

## Operations

| Operation | How |
|---|---|
| Create | Take the highest `id` in `.devkit/tickets/` plus one, zero-padded to 4 digits (0001 when empty). Write `NNNN-slug.md` with `status: open`, its kind in `labels`, and `parent` and `blocked_by` as needed. |
| Read | Read the file. The user may give a path or a bare number; find the number with `ls .devkit/tickets/NNNN-*`. |
| Set parent | Set `parent:`. |
| Block | Add the blocker's id to `blocked_by:`. |
| Open blockers | The ids in `blocked_by` whose files are not `status: done` or `status: dropped`. |
| Children | `grep -l '^parent: NNNN$' .devkit/tickets/*.md` |
| List open | `grep -l '^status: open$' .devkit/tickets/*.md`, then filter on `labels`. |
| Start | Set `status: in-progress`. |
| Label | Edit `labels:`. |
| Comment | Append under `## Comments`, starting with the date. |
| Link PR | Set `pr:`. |
| Close | Set `status: done`. |
| Drop | Set `status: dropped` and add a comment saying why. |
| Newly unblocked | After closing `NNNN`: `grep -l 'blocked_by:.*NNNN' .devkit/tickets/*.md`, then report each open one with no open blockers left. |

## Next ready

Among the children of `<parent>`: those with `status: open` and no open blockers. Take the lowest id. If none qualifies, list the open children and their blockers.
