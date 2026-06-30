# Bootstrap Audit Example

This example shows the first task after installing AI Engineering OS into a real repository.

## Starting Point

The project has:

```text
/
├── README.md
├── src/
│   └── notes-service.md
└── tests/
    └── README.md
```

AI Engineering OS has just been installed, so the project also has:

```text
AGENTS.md
CLAUDE.md
AI_OS.md
ai/
```

## Prompt

```text
Read AGENTS.md and execute ai/prompts/bootstrap-audit.md.
Do not modify business code.
Populate project-map, architecture, modules, permissions, and tool registry.
```

## Expected Agent Behavior

The agent should:

1. Read `AGENTS.md`.
2. Read `AI_OS.md`.
3. Read `ai/workflow.md`.
4. Read `ai/control/*`.
5. Inspect project structure.
6. Update only AI OS files.
7. Leave business files unchanged.
8. Report project areas and permission boundaries.

## Expected Spec Updates

`ai/spec/project-map.md`:

```text
| Area | Path | Purpose | Permission | Risk Notes |
|---|---|---|---|---|
| Source | `src/**` | notes service placeholder | ALLOW | S1 |
| Tests | `tests/**` | test documentation | ALLOW | S0-S1 |
```

`ai/spec/architecture.md`:

```text
- Project type: documentation-only minimal notes project
- Backend framework: none
- Frontend framework: none
- DB: none
- Deploy: none
```

`ai/control/permissions.md`:

```text
ALLOW:
- `ai/**`
- `src/**`
- `tests/**`

CONFIRM:
- package/build/deploy config if introduced later

READONLY:
- `.git/**`
- local env files
```

`ai/tools/registry.md`:

```text
| Tool | Type | Trust | Auth Source | Data Class | Read | Write | Allowed Tasks | Confirmation |
|---|---|---|---|---|---|---|---|---|
| filesystem | local | T1 | local workspace | repository | yes | scoped | bootstrap/docs | protected paths |
```

## Acceptance Criteria

- Business files are unchanged.
- AI OS specs reflect the actual project.
- Unknown or absent systems are marked as none, not guessed.
- `scripts/doctor.ps1 -TargetPath <project>` passes after bootstrap.
