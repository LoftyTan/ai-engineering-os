# Fullstack Notes Example

This is a planned example for demonstrating a complete AI Engineering OS development loop.

The example is intentionally stored as a walkthrough skeleton first. The actual runnable fullstack app should be added once the core standard and `doctor` checks are stable.

## Goal

Demonstrate this flow:

```text
bootstrap audit
-> API spec update
-> backend implementation
-> frontend implementation
-> Playwright verification
-> review and close
```

## Structure

```text
examples/fullstack-notes/
├── README.md
├── before/
├── after/
└── walkthrough.md
```

## Intended Stack

- Frontend: React + TypeScript + Vite
- Backend: Node.js + Express or Fastify
- DB: SQLite for local demo
- E2E: Playwright

The stack is deliberately modest so the example highlights AI OS behavior rather than framework complexity.
