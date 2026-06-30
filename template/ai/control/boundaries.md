# Architecture Boundaries

This file records cross-layer modification rules.

## Generic Layers

| Layer | Responsibility |
|---|---|
| frontend | UI, route, client state, API calls |
| backend | API implementation, business logic, auth, data access |
| db | schema, migrations, seed data |
| infra | deployment, CI/CD, runtime config |
| docs | long-form documentation |
| ai-os | agent governance files |

## Change Order

- API change: `ai/spec/api.md` -> backend -> frontend consumer -> tests.
- DB change: `ai/spec/db.md` -> migration -> backend -> tests.
- UI behavior change: `ai/spec/ui.md` -> frontend -> Playwright verification.
- Deploy change: `ai/spec/deploy.md` -> config -> smoke test -> rollback note.

## Rules

- Frontend must not directly access DB.
- Backend must not contain presentation-only UI logic.
- DB schema changes require migrations.
- Shared modules require S2 confirmation unless explicitly declared ALLOW.
- Infra and production config require S3 confirmation.
