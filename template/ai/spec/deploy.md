# Deploy Spec

Deployment and runtime config changes are high risk.

## Runtime Environments

| Env | Purpose | Data Sensitivity | Deploy Method | Notes |
|---|---|---|---|---|
| local | local development | low | manual | |
| test | shared testing | medium | bootstrap: detect or `none detected` | |
| prod | production | high | bootstrap: detect or `none detected` | S3 |

## Confirm Before Changing

- Dockerfile
- docker-compose
- CI/CD
- Nginx / gateway
- server scripts
- production env vars
- DB connection
- deployment credentials

## Rollback Template

- Change:
- Risk:
- Rollback command or procedure:
- Smoke test:
