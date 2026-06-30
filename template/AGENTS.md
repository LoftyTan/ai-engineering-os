# AGENTS.md - AI Engineering OS Root Entry

This file is the repository-level discovery entry for coding agents. Keep it short: it boots the agent into the AI OS and points to the detailed rules.

## Mandatory Startup Sequence

Before changing files, read:

1. `AGENTS.md`
2. `AI_OS.md`
3. `ai/README.md`
4. `ai/control/rules.md`
5. `ai/control/risk-levels.md`
6. `ai/control/permissions.md`
7. `ai/workflow.md`
8. task-relevant files under `ai/spec/`
9. `ai/tasks/ACTIVE.md`

## Source Of Truth

- `AGENTS.md` is the entry.
- `AI_OS.md` is the human-readable standard overview.
- `ai/` is the shared governance core.
- `docs/` is long-form background.
- `.codex/`, `.claude/`, `.agents/`, and `.cursor/` are adapters only.

## Required Workflow Pointer

All tasks follow `ai/workflow.md`.

## Risk Rule

Classify every task using `ai/control/risk-levels.md` before making changes.

## Stop Conditions

Stop and ask when any of these applies:

- requirements are ambiguous
- risk cannot be classified
- architecture must change
- DB schema must change
- shared/core/security/auth modules must change
- a new dependency is needed
- deployment or production config is touched
- fix attempts fail twice

When stopping, state the blocker, risk level, affected files, and the decision needed.
