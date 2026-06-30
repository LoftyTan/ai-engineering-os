# Error Policy

## Debug Loop

1. Observe the failure.
2. Reproduce it.
3. Classify scope and risk.
4. Trace likely root cause.
5. Form one hypothesis.
6. Patch minimally.
7. Verify.
8. Record result.

## Failure Levels

- L1: syntax, lint, formatting, obvious type error. Fix directly inside scope.
- L2: test failure or behavioral mismatch. Reproduce, trace, patch minimally.
- L3: spec conflict, architecture issue, missing requirement, external outage, repeated failure. Stop and report.

## Stop Conditions

Stop when:

- two fix attempts fail
- root cause requires architecture change
- fix needs S2/S3 permission not yet granted
- reproduction is impossible with available context
- external dependency is unavailable

## Forbidden

- random wide edits
- hiding errors
- deleting tests to pass
- weakening assertions without reason
- changing unrelated files
