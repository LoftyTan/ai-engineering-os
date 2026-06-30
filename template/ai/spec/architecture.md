# Architecture Spec

Current system facts only. Do not use this file for future wishes unless they are accepted decisions.

## System Overview

- Project type:
- Backend framework:
- Frontend framework:
- DB:
- Async/job system:
- External services:
- Deploy:
- Current business module:

## Runtime Flow

```text
Frontend
  -> API / Gateway
  -> Backend Service
  -> DB / External Systems
  -> Worker / Async Jobs
```

## Dependency Policy

New runtime dependencies require:

- reason
- alternatives
- risk
- owner confirmation for S2/S3
- update to this file or `ai/spec/decisions.md`
