# AI Engineering OS Baseline

AI Engineering OS is a repository-level governance system for agent-assisted engineering.

It lets coding agents collaborate on real software projects through explicit specs, scoped authority, risk-aware workflows, and verifiable outcomes.

It defines:

- a stable entry point
- a shared governance core
- current project facts
- task state
- risk-based autonomy
- subagent contracts
- MCP and tool governance
- verification and learning loops
- tool adapter boundaries

## Frozen Naming

```text
AI Engineering OS
AI OS
```

## Canonical Layout

```text
AGENTS.md       # discovery and boot entry
AI_OS.md        # standard overview and durable project-level orientation
CLAUDE.md       # Claude bridge only
ai/             # shared governance core
docs/           # long-form docs
.codex/         # Codex adapter
.claude/        # Claude adapter
.agents/        # reusable skill implementations
.cursor/        # Cursor adapter
```

## Entry File Responsibilities

| File | Responsibility |
|---|---|
| `AGENTS.md` | Agent boot sequence, source-of-truth pointers, stop conditions |
| `AI_OS.md` | Human-readable overview of the standard and project-level principles |
| `ai/README.md` | Navigation and responsibilities inside the `ai/` governance core |

## Core Principle

```text
Tools provide capability. The AI OS grants authority. Risk levels decide autonomy.
```

## Scope

AI OS is designed for serious full-stack and service development. It is lightweight enough for one senior developer and structured enough for a small AI-native engineering team.

It is not tied to a model provider. DeepSeek, Qwen, Kimi, GLM, Gemini, private models, and other runtimes should be handled through future profiles rather than by changing the core kernel.

## What Belongs In `ai/`

- rules
- workflow
- permissions
- risk levels
- specs
- active task state
- agent role contracts
- tool registry
- eval records
- reusable prompt templates

## What Does Not Belong In `ai/`

- tool-private config that only one product understands
- generated build output
- secrets
- production credentials
- second copies of source code

## Adapter Rule

Adapter directories may contain tool-native settings, agents, hooks, plugins, or skills. They must not define a competing project rule system.

Current first-class adapters are Codex, Claude Code, and GitHub Actions. Cursor is a shallow bridge unless the project explicitly adds deeper integration.

## Validation Rule

`scripts/doctor.ps1` validates structural health:

- manifest schema
- required paths
- declared adapters
- risk level table
- tool trust table

It does not replace human or agent review of business-code workflow contracts.

## Bootstrap Rule

When adopting this package into a real project, the first task is always:

```text
ai/prompts/bootstrap-audit.md
```

Bootstrap may update AI OS docs and specs. It must not change business code.
