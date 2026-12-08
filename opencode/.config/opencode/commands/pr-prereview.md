---
description: Pre-review a GitHub PR with me, then draft the agreed comments in its tuicr session
agent: build
---

Pre-review this pull request with me. I review and submit it in tuicr, which is open on it in the pane next to you.

!`t='$1'; repo=${t%%#*}; n=${t##*#}; echo "PR: $t"; echo "tuicr session: gh:$repo/pr/$n"; if git remote get-url origin 2>/dev/null | grep -qi "$repo" && git fetch --quiet origin "+refs/pull/${n}/head:refs/pr/${n}"; then base=$(gh pr view "$n" -R "$repo" --json baseRefName -q .baseRefName 2>/dev/null); git fetch --quiet origin "+refs/heads/${base}:refs/remotes/origin/${base}"; echo "PR head: refs/pr/$n ($(git rev-parse --short "refs/pr/$n"))"; echo "Merge base: $(git merge-base "origin/$base" "refs/pr/$n")"; else echo "PR head: unavailable, review from the diff alone"; fi`

**PR metadata:**
```
!`t='$1'; gh pr view "${t##*#}" -R "${t%%#*}" --json url,title,body,author,baseRefName,headRefName,additions,deletions,changedFiles`
```

**Diff:**
```diff
!`t='$1'; gh pr diff "${t##*#}" -R "${t%%#*}"`
```

## Rules

- Never edit files, check out branches or create worktrees: the working tree here is not the PR.
- When the diff is not enough, read the PR's code from git: `git show refs/pr/<n>:<path>`, `git grep <pattern> refs/pr/<n> -- <path>`, and `git diff <merge base> refs/pr/<n> -- <path>`.
- Never post to GitHub yourself (no `gh pr review`, no `gh api` writes): I submit from tuicr.

## Flow

1. Review the PR: what it does in a few lines, then the findings, ordered Critical, High, Medium, Low and numbered across sections, each with a `path:line` on the new side (or `old` for removed lines).
2. Right away, draft every finding as a tuicr comment in the session above, one call per comment, so they show up on the code in the tuicr pane next to you:

   ```bash
   tuicr review add --session <tuicr session> --username opencode \
     --type <issue|suggestion|question|note> \
     --target-file <path> --line <n> [--end-line <n>] [--side old] \
     "<comment>"
   ```

   Write them as review comments to the PR author, in my voice: the point first, then a short why, without the finding's number or severity. Omit `--target-file` for a review-level comment. Then tell me they are in tuicr and wait.
3. Discuss with me. When a finding is dropped or reworded, update its draft: find its `id` with `tuicr review comments --session <tuicr session>`, delete it with `tuicr review delete --session <tuicr session> --comment-id <id>`, then add the new version.
4. When I mention my tuicr comments, read them with `tuicr review comments --session <tuicr session>`. Comments whose `author` is `opencode` are your drafts; I may have edited or deleted some.
