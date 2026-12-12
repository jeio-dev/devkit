# Tracker: GitHub Issues

Issues live in the repo named by `github.repo` in `.devkit/config.yml`. Pass `--repo <github.repo>` to every `gh issue` command, and use it as `{owner}/{repo}` in `gh api` paths, so a fork never files upstream. Needs gh 2.94 or later.

## Contents

- Operations
- Next ready
- Labels

## Operations

| Operation | Command |
|---|---|
| Create | `gh issue create --title "<title>" --label <kind> --body-file <file>`; add `--parent <n>` and `--blocked-by <n>,<n>` as needed. Prints the new issue URL. |
| Read | `gh issue view <n> --json number,title,body,labels,state,comments` |
| Set parent | `gh issue edit <parent> --add-sub-issue <n>` |
| Block | `gh issue edit <n> --add-blocked-by <blocker>` |
| Open blockers | `gh api repos/{owner}/{repo}/issues/<n> --jq .issue_dependencies_summary.blocked_by` (0 means unblocked) |
| Children | `gh api --paginate repos/{owner}/{repo}/issues/<parent>/sub_issues` |
| List open | `gh issue list --state open --label <label> --json number,title,labels` |
| Start | `gh issue edit <n> --add-label in-progress` |
| Label | `gh issue edit <n> --add-label <label>` or `--remove-label <label>` |
| Comment | `gh issue comment <n> --body-file <file>` |
| Link PR | Put `Closes #<n>` in the PR body, one line per ticket. |
| Close | Merging a PR with `Closes #<n>` closes it. Otherwise `gh issue comment <n> --body "<why>"`, then `gh issue close <n>`. |
| Drop | `gh issue close <n> --reason "not planned" --comment "<why>"` |
| Newly unblocked | After closing `<n>`: `gh issue view <n> --json blocking --jq '.blocking.nodes[] | select(.state=="OPEN") | .number'`, then report each whose open-blocker count is now 0. |

Write multi-line bodies to a temp file and pass `--body-file`; don't inline them.

## Next ready

The lowest-numbered open child of `<parent>` with no `in-progress` label and no open blockers:

```bash
gh api --paginate repos/{owner}/{repo}/issues/<parent>/sub_issues --jq '.[]
  | select(.state == "open"
      and .issue_dependencies_summary.blocked_by == 0
      and ([.labels[].name] | index("in-progress") | not))
  | .number' | sort -n | head -1
```

No output means nothing is ready: list the open children and their blockers instead.

## Labels

devkit-setup creates any of these the repo lacks. Never rename or delete labels the repo already has.

| Label | Means |
|---|---|
| `goal` | Work over one session; parent of its features |
| `goal:decision` | A split-shaping question that needs its own session |
| `feature` | One session of work |
| `ticket` | Part of a feature, owning named scenarios |
| `idea` | A backlog capture, not yet defined |
| `bug` | Follow-up: the spec is right, the code is wrong; re-enters at build |
| `spec-gap` | Follow-up: the spec misses a case or contradicts itself; re-enters at spec-out |
| `unclear` | Follow-up: nobody can say what correct is yet; re-enters at define-feature |
| `in-progress` | Being built |
| `blocks-merge` | A follow-up that keeps its PR in draft until fixed |
| `manual` | Has steps only the user can do, listed under Manual steps |

Done is a closed issue. Dropped is closed as "not planned".
