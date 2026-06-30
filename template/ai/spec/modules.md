# Modules Spec

## Module Table

| Module | Path | Responsibility | Public Interface | Permission | Risk |
|---|---|---|---|---|---|
| bootstrap: pending | bootstrap: detect | bootstrap: infer from files | bootstrap: detect if visible | bootstrap: classify | S0-S3 |

## Rules

- A module owns its internals.
- Cross-module calls use stable interfaces.
- Shared modules require justification.
- New modules must be registered here before implementation.
