# Bootstrap Audit Prompt

Follow root `AGENTS.md` and `ai/workflow.md`.

Task: adapt AI Engineering OS to the current project without modifying business code.

Requirements:

1. Scan repository structure.
2. Identify workspace, backend, frontend, DB, infra, docs, adapter dirs, generated output, and third-party dirs.
3. Update `ai/spec/project-map.md`.
4. Update `ai/spec/architecture.md`.
5. Update `ai/spec/modules.md`.
6. Update `ai/control/permissions.md`.
7. Register available tools in `ai/tools/registry.md`.
8. Mark each area ALLOW, CONFIRM, or READONLY.
9. Classify high-risk areas as S2 or S3.
10. Output an audit report.
11. Do not refactor.
12. Do not move files.
13. Do not delete files.
14. Do not write business code.

## Required Outputs

Update only AI OS files unless the human owner explicitly asks otherwise.

### `ai/spec/project-map.md`

Record:

- detected workspace root
- application areas and paths
- generated output directories
- third-party or vendored directories
- adapter/tool directories
- permission classification for each area
- risk notes for CONFIRM or READONLY areas

Use `none detected` when an area does not exist. Do not invent backend, frontend, DB, or infra roots.

### `ai/spec/architecture.md`

Record current facts:

- project type
- backend framework, or `none detected`
- frontend framework, or `none detected`
- DB, or `none detected`
- async/job system, or `none detected`
- external services, or `none detected`
- deploy/runtime config, or `none detected`
- known test commands, or `none detected`

Do not record future wishes as current architecture.

### `ai/spec/modules.md`

Record each detected module with:

- path
- responsibility inferred from files
- public interface if visible
- permission classification
- risk level

If module ownership is unclear, mark it as `bootstrap: needs owner review`.

### `ai/control/permissions.md`

Update ALLOW / CONFIRM / READONLY based on actual paths.

Default to CONFIRM for:

- shared/core modules
- package/build configuration
- auth/security/gateway code
- DB schema and migrations
- deployment and CI/CD

Default to READONLY for:

- `.git/**`
- dependency directories
- build output
- logs
- local secrets
- vendored third-party source

### `ai/tools/registry.md`

Register only tools that are actually available or clearly expected by the repository.

For each tool, record:

- type
- trust level
- auth source
- data class
- read capability
- write capability
- allowed tasks
- confirmation rule

Use `not configured` instead of placeholder server names.

### Audit Report

Finish with:

- files inspected
- AI OS files changed
- business files changed, expected `none`
- key detected areas
- ALLOW / CONFIRM / READONLY summary
- high-risk notes
- recommended next human review

## Acceptance Criteria

- Business code is unchanged.
- Generated specs describe the actual project, not a guessed architecture.
- Absent areas are marked `none detected`.
- No unresolved placeholder markers remain in updated AI OS files.
- `scripts/doctor.ps1 -TargetPath .` passes after the audit, or remaining doctor failures are explained.
