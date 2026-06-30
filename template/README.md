# AI Engineering OS Standard Package

This is a tool-neutral repository governance package for agent-assisted software engineering.

It is designed for serious full-stack and service development: APIs, databases, UI, deployment, shared modules, and production risk.

## Read First

```text
AI_OS.md
```

## Core Rule

```text
AGENTS.md is the entry. ai/ is the governance core. Adapter directories translate the core into tool-native behavior.
```

## Validation

The installed project includes:

```text
ai/os.manifest.json
```

Run `scripts/doctor.ps1` to validate the installed structure.

The current package uses Vendor Mode: `scripts/doctor.ps1` is installed into the target repository. Future Tool Mode may run validation from an external CLI or package.

## Structure

```text
/
├── AGENTS.md
├── CLAUDE.md
├── AI_OS.md
├── ai/
├── docs/
├── .codex/
├── .claude/
├── .agents/
└── .cursor/
```

## Adoption

1. Copy this package into the project root.
2. Ask the agent to read `AGENTS.md`.
3. Run `ai/prompts/bootstrap-audit.md`.
4. Review generated project map and permission boundaries.
5. Start real tasks only after bootstrap is accepted.
