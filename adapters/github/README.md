# GitHub Adapter Templates

This directory contains GitHub integration templates for AI Engineering OS.

## Workflow

Copy this file into a target repository:

```text
adapters/github/workflows/ai-os-doctor.yml
```

as:

```text
.github/workflows/ai-os-doctor.yml
```

The workflow expects the repository to contain:

- `AGENTS.md`
- `ai/os.manifest.json`
- the AI OS core under `ai/`
- `scripts/doctor.ps1`

The standard init scripts install `scripts/doctor.ps1` into the target repository so the workflow can run without referencing this tool repository.
