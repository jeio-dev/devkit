<!-- devkit tracker template: github, version 3 -->
# Tracker: GitHub Issues

Issues live in `OWNER/NAME`. Pass `--repo OWNER/NAME` to every `gh issue` command, so a fork never files upstream. Needs gh 2.94 or later.

## Contents

- Operations
- Docs
- Next ready

## Operations

| Operation | Command |
|---|---|
| Create | `gh issue create --repo OWNER/NAME --title "<title>" --label <kind> --body-file <file>`; add `--parent <n>` and `--blocked-by <n>,<n>` as needed. Prints the new issue URL. |
| Read | `gh issue view <n> --repo OWNER/NAME --json number,title,body,labels,state,comments` |
| Set parent | `gh issue edit <parent> --repo OWNER/NAME --add-sub-issue <n>` |
| Block | `gh issue edit <n> --repo OWNER/NAME --add-blocked-by <blocker>` |
| Open blockers | `gh api repos/OWNER/NAME/issues/<n> --jq .issue_dependencies_summary.blocked_by` (0 means unblocked) |
| Parent | `gh api repos/OWNER/NAME/issues/<n>/parent --jq .number` |
| Children | `gh api --paginate repos/OWNER/NAME/issues/<parent>/sub_issues` |
| List open | `gh issue list --repo OWNER/NAME --state open --label <label> --json number,title,labels` |
| List in progress | `gh issue list --repo OWNER/NAME --state open --label in-progress --json number,title,labels` |
| Start | `gh issue edit <n> --repo OWNER/NAME --add-label in-progress` |
| Label | `gh issue edit <n> --repo OWNER/NAME --add-label <label>` or `--remove-label <label>` |
| Comment | `gh issue comment <n> --repo OWNER/NAME --body-file <file>` |
| Link PR | Put `Closes #<n>` in the PR body, one line per ticket. For a PR that already exists, read its body, add the line, and `gh pr edit <n> --repo OWNER/NAME --body-file <file>`. |
| Find PR | `gh pr view <branch or n> --repo OWNER/NAME --json number,title,body,headRefName,isDraft,state` |
| Check out | `gh pr checkout <n> --repo OWNER/NAME` |
| Diff | `gh pr diff <n> --repo OWNER/NAME` |
| Draft | `gh pr ready <n> --repo OWNER/NAME --undo` |
| Ready | `gh pr ready <n> --repo OWNER/NAME` |
| Merge | `gh pr merge <n> --repo OWNER/NAME --<method>`, where `<method>` is `github.merge_method` in `.devkit/config.yml` (`squash`, `merge` or `rebase`). Merging closes every issue the PR body lists with `Closes #<n>`. |
| Close | Merging a PR with `Closes #<n>` closes it. Otherwise `gh issue comment <n> --repo OWNER/NAME --body "<why>"`, then `gh issue close <n> --repo OWNER/NAME`. |
| Drop | `gh issue close <n> --repo OWNER/NAME --reason "not planned" --comment "<why>"` |
| Newly unblocked | After closing `<n>`: `gh issue view <n> --repo OWNER/NAME --json blocking --jq '.blocking.nodes[] | select(.state=="OPEN") | .number'`, then report each whose open-blocker count is now 0. |

Write multi-line bodies to a temp file and pass `--body-file`; don't inline them.

## Docs

Docs live in issue bodies:

- `goal`: the whole body of the goal issue.
- `intent`: the feature issue's body from the `## Intent` line up to the `## Spec` line, or to the end of the body if there is no Spec.
- `spec`: the feature issue's body from the `## Spec` line to the end of the body.

The doc's own headings inside those bounds are kept as written.

| Operation | Command |
|---|---|
| Read doc | `gh issue view <n> --repo OWNER/NAME --json body --jq .body`, then take the text within the doc's bounds. |
| Write doc | Read the body, replace the text within the doc's bounds (or add the section, keeping Intent before Spec), write the whole body to a temp file, then `gh issue edit <n> --repo OWNER/NAME --body-file <file>`. Never drop the other section. |

## Next ready

The lowest-numbered open child of `<parent>` with no `in-progress` label and no open blockers:

```bash
gh api --paginate repos/OWNER/NAME/issues/<parent>/sub_issues --jq '.[]
  | select(.state == "open"
      and .issue_dependencies_summary.blocked_by == 0
      and ([.labels[].name] | index("in-progress") | not))
  | .number' | sort -n | head -1
```

No output means nothing is ready: list the open children and their blockers instead.

Done is a closed issue. Dropped is closed as "not planned".
