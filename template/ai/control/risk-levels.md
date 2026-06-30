# Risk Levels

Risk levels decide agent autonomy.

| Level | Meaning | Examples | Agent Behavior |
|---|---|---|---|
| S0 | Read-only or docs-only | analysis, wording, comments, non-contract docs | may proceed and record |
| S1 | Local low-risk change | single module fix, isolated test, small UI copy | plan first, then may execute |
| S2 | Contract or shared behavior change | API, DB, UI flow, shared module, auth-adjacent code | update spec, show diff, wait for confirmation |
| S3 | High-risk operational/security change | production config, secrets, destructive migration, payment, auth core, dependency chain | stop, explain risk, provide rollback, wait |

## Defaults

- Unknown risk defaults to S2.
- Production data access defaults to S3.
- Deployment changes default to S3.
- New dependencies default to S2; security-sensitive dependencies default to S3.

## Override Policy

Human owner override is allowed only when recorded in `ai/tasks/ACTIVE.md` with:

- requested override
- reason
- risk
- rollback
- confirmation status
