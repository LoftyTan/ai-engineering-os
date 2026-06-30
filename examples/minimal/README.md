# Minimal Example

This example is intentionally small. It represents a tiny repository before AI Engineering OS is installed.

## Try It

From the repository root:

```powershell
pwsh -NoProfile -ExecutionPolicy Bypass -File scripts/init.ps1 -TargetPath examples/minimal/project -Force
```

Or:

```bash
bash scripts/init.sh examples/minimal/project --force
```

Then inspect:

```text
examples/minimal/project/AGENTS.md
examples/minimal/project/ai/
```

## Why This Example Is Small

The purpose is to show the bootstrap shape, not to demonstrate a full application stack.

Full real-project examples should live in separate repositories so they can have their own dependencies, commit history, and issue flow.
