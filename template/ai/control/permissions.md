# Permission Boundaries

This file must be adapted during bootstrap.

## ALLOW

Default writable areas:

- `ai/**`
- `docs/**`
- task-owned feature module
- task-related tests

## CONFIRM

Ask before modifying:

- shared/core modules
- global configuration
- package/build configuration
- DB schema and migrations
- auth, gateway, security rules
- CI/CD
- deployment scripts
- production runtime config

## READONLY

Default read-only areas:

- `.git/**`
- `node_modules/**`
- `dist/**`
- `build/**`
- `coverage/**`
- `logs/**`
- `archive/**`
- third-party vendored source
- production secrets or credentials

## Confirmation Format

When touching CONFIRM or READONLY areas, provide:

1. target path
2. reason
3. alternatives
4. impact
5. risk level
6. rollback
7. explicit confirmation request
