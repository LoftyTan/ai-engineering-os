# Project Map

Generated during bootstrap.

## Workspace

```text
/
├── AGENTS.md
├── ai/
├── docs/
├── backend-root/      # bootstrap: replace with actual path or remove if absent
├── frontend-root/     # bootstrap: replace with actual path or remove if absent
├── db-root/           # bootstrap: replace with actual path or remove if absent
├── infra-root/        # bootstrap: replace with actual path or remove if absent
└── adapter-dirs/      # bootstrap: replace with actual adapter paths
```

## Application Areas

| Area | Path | Purpose | Permission | Risk Notes |
|---|---|---|---|---|
| AI OS | `ai/**` | agent governance | ALLOW | S0-S1 |
| Docs | `docs/**` | long-form docs | ALLOW | S0-S1 |
| Backend | bootstrap: detect or `none detected` | backend code | bootstrap: classify | classify by module |
| Frontend | bootstrap: detect or `none detected` | frontend code | bootstrap: classify | Playwright for UI |
| DB | bootstrap: detect or `none detected` | schema/migration | CONFIRM | S2-S3 |
| Infra | bootstrap: detect or `none detected` | deploy/CI/runtime | CONFIRM | S3 |
