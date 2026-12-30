# Development Workflow

> This file extends [common/git-workflow.md](./git-workflow.md) with the full feature development process that happens before git operations.

The Feature Implementation Workflow describes the development pipeline: research, planning, TDD, code review, and then committing to git.

## Feature Implementation Workflow

0. **Research & Reuse**
   - When the work needs a substantial capability the codebase does not already have, look for an existing library or implementation (package registries, `gh search`) before writing one. Prefer adopting it when it meets the requirement and the project can accept the added dependency.
   - Confirm API behavior and version-specific details in primary vendor docs.

1. **Plan**
   - When the change spans several files or has open design questions, settle the approach, dependencies, and risks before coding.
   - Write planning documents when the user asks for them or the project keeps them.

2. **TDD Approach**
   - Write tests first (RED)
   - Implement to pass tests (GREEN)
   - Refactor (IMPROVE)
   - Verify 80%+ coverage

3. **Code Review**
   - Review the change after writing code
   - Address CRITICAL and HIGH issues
   - Fix MEDIUM issues when possible

4. **Commit & Push**
   - Detailed commit messages
   - Follow conventional commits format
   - See [git-workflow.md](./git-workflow.md) for commit message format and PR process

5. **Pre-Review Checks**
   - Verify all automated checks (CI/CD) are passing
   - Resolve any merge conflicts
   - Ensure branch is up to date with target branch
   - Only request review after these checks pass
