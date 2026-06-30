# Fullstack Notes Walkthrough

This walkthrough will become the canonical end-to-end example for AI Engineering OS.

## Scenario

Add a notes list page backed by an API and local database.

## Step 1 - Bootstrap

Install AI Engineering OS into the example project and run:

```text
Read AGENTS.md and execute ai/prompts/bootstrap-audit.md.
Do not modify business code.
```

Expected result:

- `ai/spec/project-map.md` identifies frontend, backend, DB, and tests.
- `ai/control/permissions.md` marks DB and deploy as CONFIRM.
- `ai/tools/registry.md` registers filesystem and Playwright.

## Step 2 - Feature Intake

Task:

```text
Add a notes list page at /notes.
The page loads notes from GET /api/notes.
Each note has id, title, body, and createdAt.
```

Expected risk:

```text
S2, because the task changes API and UI contracts.
```

## Step 3 - Spec First

Expected spec updates:

- `ai/spec/api.md`: add `GET /api/notes`.
- `ai/spec/ui.md`: add notes list page.
- `ai/spec/db.md`: register `notes` table if not present.

## Step 4 - Implementation

Expected order:

1. DB migration if required.
2. Backend route and tests.
3. Frontend API client and page.
4. Playwright verification.

## Step 5 - Close

Expected closeout:

- test commands and results recorded
- Playwright evidence recorded
- `ai/tasks/ACTIVE.md` closed
- `ai/spec/decisions.md` updated only if a durable decision was made
