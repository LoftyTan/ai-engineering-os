# Skill Catalog

Skills are reusable procedures. They are not project truth.

## Skill Template

| Skill | Purpose | Trigger | Inputs | Outputs | Risk |
|---|---|---|---|---|---|
| UI spec extraction | turn design into `ai/spec/ui.md` | UI implementation | design/source page | UI spec diff | S1-S2 |
| API contract review | review API changes | API work | API spec and code | compatibility findings | S2 |
| DB migration review | review migration risk | DB change | DB spec and migration | migration risk report | S2-S3 |
| Playwright triage | debug UI test failure | browser failure | trace, screenshot, logs | root cause and fix plan | S1-S2 |
| Security review | inspect sensitive changes | auth/secrets/prod | diff and specs | risk report | S3 |

## Rules

- Skills may recommend changes.
- Skills must respect `ai/control/risk-levels.md`.
- Durable facts discovered by skills must be written to `ai/spec/`.
