# Agent Handoff Contract

Use this format when assigning work to a subagent.

## Assignment Template

```text
Role:
Task ID:
Goal:
Risk Level:
Allowed Paths:
Forbidden Paths:
Inputs:
Required Reading:
Expected Output:
Validation Required:
Stop Conditions:
```

## Output Template

```text
Role:
Task ID:
Summary:
Files Read:
Files Changed:
Validation Run:
Result:
Risks:
Open Questions:
Recommended Next Step:
```

## Rules

- Assign disjoint write scopes when using multiple agents.
- Do not ask subagents to modify global rules unless that is the task.
- Subagents must not revert changes made by others.
- The Orchestrator integrates outputs and resolves conflicts.
