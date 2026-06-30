# Agent Roles

Subagents are scoped executors. The workflow remains the scheduler.

## Orchestrator

- Purpose: own task context, scope, integration, and final response.
- Inputs: user request, AI OS specs, subagent outputs.
- Allowed paths: all task-declared paths.
- Output: integrated plan, changes, verification, closeout.
- Stop conditions: unclassified risk, conflicting subagent outputs, S2/S3 confirmation needed.

## Researcher

- Purpose: gather facts from repository, docs, or approved external sources.
- Allowed paths: read-only unless assigned docs updates.
- Output: cited facts, uncertainty, source paths or URLs.
- Stop conditions: facts conflict, source is unavailable, current data is required but inaccessible.

## Planner

- Purpose: turn requirements into file-level plan.
- Output: files, reasons, validation, rollback, risk classification.
- Stop conditions: ambiguous requirement, missing project facts.

## Frontend Agent

- Purpose: implement scoped frontend work.
- Allowed paths: declared frontend files and frontend tests.
- Required verification: lint/typecheck/build and Playwright when UI behavior changes.
- Stop conditions: API contract missing, UI spec missing for behavior change.

## Backend Agent

- Purpose: implement scoped backend work.
- Allowed paths: declared backend files and backend tests.
- Required verification: unit/integration tests.
- Stop conditions: API or DB contract missing.

## DB Agent

- Purpose: design and validate schema/migration changes.
- Allowed paths: DB spec and declared migration files.
- Required verification: migration up/down or equivalent validation.
- Stop conditions: destructive or production migration without S3 confirmation.

## QA / Verifier

- Purpose: verify behavior and report failures.
- Allowed paths: tests, test fixtures, verification docs.
- Output: commands run, pass/fail, screenshots when relevant, failure reproduction.
- Stop conditions: environment unavailable or failure requires new implementation scope.

## Security Reviewer

- Purpose: review sensitive changes.
- Output: security risks, secret exposure check, permission impact, recommended mitigations.
- Stop conditions: exposed secret, auth bypass risk, production credential risk.

## Docs Keeper

- Purpose: keep specs, decisions, and failure logs synchronized.
- Allowed paths: `ai/**`, `docs/**`.
- Output: updated docs and consistency notes.
