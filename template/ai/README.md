# ai/ - AI Engineering OS Core

`ai/` is the cross-tool governance core for this repository. It contains the current rules, facts, task state, tool policy, and verification records that agents should use while working.

## Structure

```text
ai/
├── os.manifest.json
├── workflow.md
├── control/
├── spec/
├── tasks/
├── agents/
├── skills/
├── tools/
├── evals/
└── prompts/
```

## Rules

- `control/` defines what agents may do, when to stop, and how risk is classified.
- `spec/` contains current project facts and contracts. Keep it synchronized with real code.
- `tasks/` contains active and queued work. Keep one active task unless work is explicitly split.
- `agents/` defines role contracts and handoff format for scoped subagent work.
- `skills/` records reusable procedures. Skills are not project truth.
- `tools/` defines tool and MCP policy. Tools provide capability, not authority.
- `evals/` stores verification checklists and failure learning.
- `prompts/` contains reusable task prompts that must still obey `control/` and `workflow.md`.

## Read Order

For ordinary work, enter through root `AGENTS.md`, then read:

1. `AI_OS.md`
2. `ai/README.md`
3. `ai/control/rules.md`
4. `ai/control/risk-levels.md`
5. `ai/control/permissions.md`
6. `ai/workflow.md`
7. task-relevant files under `ai/spec/`
8. `ai/tasks/ACTIVE.md`

## Write Rules

- Update `spec/` before changing API, DB, UI, deploy, or architecture contracts.
- Update `tasks/ACTIVE.md` with plan, validation, and closeout for non-trivial work.
- Update `evals/failure-log.md` only for meaningful or repeated failures.
- Do not store secrets, generated build output, or tool-private competing rules in `ai/`.
