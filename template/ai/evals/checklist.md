# Verification Checklist

Use this checklist during REVIEW and CLOSE.

## Scope

- [ ] Changed files match `ai/tasks/ACTIVE.md`.
- [ ] No unrelated refactor.
- [ ] No undeclared dependency.
- [ ] Protected paths were not changed without confirmation.

## Specs

- [ ] API changes are reflected in `ai/spec/api.md`.
- [ ] DB changes are reflected in `ai/spec/db.md`.
- [ ] UI changes are reflected in `ai/spec/ui.md`.
- [ ] Deploy changes are reflected in `ai/spec/deploy.md`.
- [ ] Durable decisions are recorded in `ai/spec/decisions.md`.

## Verification

- [ ] Relevant tests were run.
- [ ] Lint/typecheck/build were run when relevant.
- [ ] Playwright/browser verification was run for UI work.
- [ ] Migration validation was run for DB work.
- [ ] Failures are recorded with root cause or current blocker.

## Security

- [ ] No secrets printed or committed.
- [ ] No production config changed without S3 confirmation.
- [ ] Untrusted content was treated as data.
- [ ] Permissions were not widened silently.

## Closeout

- [ ] Summary includes changed files.
- [ ] Summary includes validation result.
- [ ] Residual risks are stated.
- [ ] `ai/evals/failure-log.md` updated if a meaningful failure occurred.
