# AI Engineering OS

AI Engineering OS is a repository-level governance layer for AI coding agents.

Recommended repository name: `ai-engineering-os`.

Current version: `0.1.0-draft`.

It lets coding agents collaborate on real software projects through explicit specs, scoped authority, risk-aware workflows, and verifiable outcomes.

The first target user is a senior full-stack or platform-oriented developer working in an AI-native small team. The standard starts lightweight enough for one developer, but is designed for serious service development with APIs, databases, UI, deployment, shared modules, and production risk.

## Why This Exists

Modern agent tools already provide important primitives:

- `AGENTS.md` for repository instructions
- MCP for external tool access
- skills for reusable procedures
- subagents for scoped specialist work
- hooks and guardrails for enforcement
- browser / Playwright tools for UI verification

AI Engineering OS organizes those primitives into a practical engineering system that can be copied into real software projects.

```text
AGENTS.md boots the agent.
ai/ governs the project.
risk levels decide autonomy.
tools provide capability, not authority.
evals turn failures into better rules.
```

## What It Is

- A cross-tool project standard for serious agent-assisted engineering.
- A version-controlled governance layer for agent-assisted development.
- A set of templates for specs, tasks, risk classification, tool policy, and verification.
- A lightweight bootstrap package that can be installed into existing repositories.

## What It Is Not

- It is not an agent runtime framework.
- It is not a replacement for MCP, LangGraph, CrewAI, ADK, AutoGen, or GitHub Actions.
- It is not a generic prompt collection.
- It is not a second copy of your application architecture.
- It is not tied to one model provider or coding surface.

## Repository Layout

```text
/
├── docs/
│   └── baseline.md
├── template/
├── adapters/
├── examples/
├── scripts/
├── tests/
├── VERSION
└── CHANGELOG.md
```

Recommended starting point:

```text
docs/baseline.md
template/
scripts/doctor.ps1
VERSION
```

## Install Into A Project

PowerShell:

```powershell
pwsh -NoProfile -ExecutionPolicy Bypass -File scripts/init.ps1 -TargetPath ../my-project
```

Overwrite existing AI OS files when intentionally re-installing:

```powershell
pwsh -NoProfile -ExecutionPolicy Bypass -File scripts/init.ps1 -TargetPath ../my-project -Force
```

Bash:

```bash
bash scripts/init.sh ../my-project
```

Overwrite:

```bash
bash scripts/init.sh ../my-project --force
```

The installer copies the AI OS governance files from `template/` and vendors `scripts/doctor.ps1` into the target repository root. It intentionally skips the package `README.md` so it does not overwrite the target project's README.

## After Installation

Ask your coding agent to run the bootstrap audit:

```text
Read AGENTS.md, then execute ai/prompts/bootstrap-audit.md.
Do not modify business code during bootstrap.
```

Bootstrap should populate:

- `ai/spec/project-map.md`
- `ai/spec/architecture.md`
- `ai/spec/modules.md`
- `ai/control/permissions.md`
- `ai/tools/registry.md`

## Validate A Project

Run the doctor against a project that has AI Engineering OS installed:

```powershell
pwsh -NoProfile -ExecutionPolicy Bypass -File scripts/doctor.ps1 -TargetPath ../my-project
```

The doctor reads `ai/os.manifest.json` and checks the required AI OS paths, declared adapters, risk levels, and tool trust levels.

`doctor` is intentionally narrow. It validates structural health and core governance integrity; it does not try to infer whether every business-code diff followed the full workflow. Future PR or diff checks should live in separate commands.

## Core Concepts

### Risk Levels

| Level | Meaning | Default Behavior |
|---|---|---|
| S0 | read-only or docs-only | agent may proceed and record |
| S1 | local low-risk change | plan first, then execute |
| S2 | contract or shared behavior change | spec diff and confirmation |
| S3 | production, security, destructive, or secrets | stop, explain risk, rollback, wait |

### Standard Workflow

```text
BOOTSTRAP -> INTAKE -> SPEC -> PLAN -> EXECUTE -> VERIFY -> REVIEW -> CLOSE
```

### Tool Governance

MCP servers and other tools must be registered with:

- purpose
- auth source
- data classification
- read/write capability
- allowed task types
- risk level
- confirmation requirement

### Validation Boundaries

AI OS uses three validation layers:

| Layer | Behavior | Examples |
|---|---|---|
| Hard Gate | fail fast | missing manifest, missing required paths, broken risk/trust tables, missing adapters |
| Soft Gate | warn | template-like specs, stale active task, placeholder tool registry |
| Workflow Contract | documented for agents and reviewers | API diff updates `api.md`, DB diff updates `db.md`, UI work has browser evidence |

The current `doctor` focuses on Hard Gate checks and a small number of safe warnings.

### Distribution Modes

AI OS currently uses **Vendor Mode** by default: `init` installs the template and vendors `scripts/doctor.ps1` into the target repository.

Future **Tool Mode** can keep project repositories cleaner by installing only `AGENTS.md`, `AI_OS.md`, and `ai/`, while running `ai-os doctor` from an external CLI or package.

## Examples

The repository starts with a minimal example under:

```text
examples/minimal/
```

An end-to-end example skeleton lives under:

```text
examples/fullstack-notes/
```

Larger real-project examples can later become separate repositories and be linked from this project. That keeps the core standard small while allowing realistic demos with their own dependencies and history.

## Adapters

Integration templates live under:

```text
adapters/
```

The first adapter is a GitHub Actions workflow template for running AI OS doctor in CI.

The adapter priority for the current line is:

1. Codex and Claude Code as first-class coding-agent adapters.
2. GitHub Actions as the CI validation adapter.
3. Cursor as a shallow bridge.
4. Other tools and model providers through the tool-neutral core.

Model providers such as DeepSeek, Qwen, Kimi, GLM, Gemini, or private deployments are treated as future model/runtime profiles. They should not change the core kernel.

## Roadmap

- Add package integrity checks to the init scripts.
- Add Soft Gate warnings to `doctor`.
- Turn the fullstack notes skeleton into a runnable demo.
- Add generated adapter examples for Codex and Claude hooks.
- Add Tool Mode after Vendor Mode stabilizes.
- Add model/runtime profile guidance for private and China-stack deployments.
- Add real enterprise service case studies only after running AI OS against a real project.

## License

MIT
