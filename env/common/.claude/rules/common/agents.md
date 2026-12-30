# Agent Orchestration

## Available Agents

| Agent | Purpose | When to Use |
|-------|---------|-------------|
| security-reviewer | Security analysis | Before commits |

## Delegating to Subagents

Each subagent re-establishes context and reports back, and you then read its report. Delegate when the payoff clearly exceeds that overhead.

- Actively hand large, independent tracks to subagents and run them in parallel, such as a wide multi-file investigation or unrelated modules.
- Work directly when a handful of tool calls would finish the job, and when checking your own work. Delegation and reviews that the user, a skill, or another rule explicitly asks for still run.
- Prefer one subagent over several when one is enough. When you launch several for independent work, send them in one message.
- Brief each one precisely the first time.
