# Tool Registry

Register available tools here.

## Trust Levels

| Level | Meaning |
|---|---|
| T0 | local read-only |
| T1 | local write inside workspace |
| T2 | external read |
| T3 | external write |
| T4 | production or sensitive data access |

## Tool Table

| Tool | Type | Trust | Auth Source | Data Class | Read | Write | Allowed Tasks | Confirmation |
|---|---|---|---|---|---|---|---|---|
| filesystem | MCP/local | T1 | local workspace | repo | yes | yes, scoped | code/docs | CONFIRM for protected paths |
| github | MCP/API | T3 | `GITHUB_TOKEN` | repo/issues | yes | yes | branch/PR/issues | CONFIRM for external writes |
| database | MCP/API | T4 | `DATABASE_URL` | app data | yes | migration only | debug/migration | S3 for prod |
| playwright | MCP/browser | T1/T2 | local/browser | UI/session | yes | browser actions | UI verify | no prod side effects |
| design | MCP/API | T2 | design token | design files | yes | maybe | UI spec | CONFIRM for writes |

## Data Classes

- public
- repository
- internal
- personal
- production
- secret

Secret and production data default to S3.
