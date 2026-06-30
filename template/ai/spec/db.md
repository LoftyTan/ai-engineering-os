# DB Contract Spec

DB changes must be registered here before migrations and backend code.

## Table Template

### Table: <table_name>

| Column | Type | Nullable | Default | Description |
|---|---|---|---|---|

## Migration Template

### Migration: <id>

- Reason:
- Risk:
- Up:
- Down:
- Data Backfill:
- Lock / Performance Notes:
- Rollback:
- Validation:

## Rules

- No implicit schema changes from application code.
- Every schema change requires a migration.
- Destructive production migrations are S3.
