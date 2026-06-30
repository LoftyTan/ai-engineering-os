# AI Engineering OS Workflow

This is the standard task workflow.

```text
BOOTSTRAP -> INTAKE -> SPEC -> PLAN -> EXECUTE -> VERIFY -> REVIEW -> CLOSE
```

## Step 0 - BOOTSTRAP

Use only when installing AI OS into a real project.

- scan repository structure
- populate `ai/spec/project-map.md`
- populate `ai/spec/architecture.md`
- populate `ai/spec/modules.md`
- populate `ai/control/permissions.md`
- do not edit business code

## Step 1 - INTAKE

- restate the task goal
- classify risk using `ai/control/risk-levels.md`
- identify impact areas
- update `ai/tasks/ACTIVE.md`
- decide whether confirmation is required

## Step 2 - SPEC

Update specs before implementation when contracts or durable facts change.

- architecture: `ai/spec/architecture.md`
- modules: `ai/spec/modules.md`
- API: `ai/spec/api.md`
- DB: `ai/spec/db.md`
- UI: `ai/spec/ui.md`
- deploy: `ai/spec/deploy.md`
- decisions: `ai/spec/decisions.md`

## Step 3 - PLAN

Produce a file-level plan:

- file path
- action
- reason
- validation
- rollback

For multi-agent work, assign disjoint scopes using `ai/agents/handoff.md`.

## Step 4 - EXECUTE

- make minimal changes
- stay inside declared scope
- update specs when implementation reveals fact changes
- do not introduce undeclared dependencies
- log meaningful implementation notes in `ai/tasks/ACTIVE.md`

## Step 5 - VERIFY

Run relevant validation:

- lint
- typecheck
- unit tests
- integration tests
- build
- migration validation
- Playwright / browser checks
- security checks

## Step 6 - REVIEW

Review against:

- declared scope
- specs
- permissions
- risk level
- tests
- security
- rollback

## Step 7 - CLOSE

- record final result in `ai/tasks/ACTIVE.md`
- update `ai/spec/decisions.md` for durable decisions
- update `ai/evals/failure-log.md` for meaningful failures
- summarize changed files and validation results
