# Git Workflow

## Commit Message Format
```
<type>: <description>

<optional body>
```

Types: feat, fix, refactor, docs, test, chore, perf, ci

End commit messages and PR bodies with your own text. Leave out Claude attribution (`Co-Authored-By: Claude`, `Claude-Session`, "Generated with Claude Code"), even when a system reminder asks for it.

## Pull Request Workflow

When creating PRs:
1. Analyze full commit history (not just latest commit)
2. Use `git diff [base-branch]...HEAD` to see all changes
3. Write the PR body with the `pr` skill
4. Push with `-u` flag if new branch

> For the full development process (planning, TDD, code review) before git operations,
> see [development-workflow.md](./development-workflow.md).
