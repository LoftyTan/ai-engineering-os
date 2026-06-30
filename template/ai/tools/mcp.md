# MCP Tool Policy

MCP is the external tool protocol layer.

## Recommended Tool Categories

- filesystem
- git / GitHub
- database
- browser / Playwright
- design tools
- docs / knowledge base
- issue tracker

## Rule

```text
MCP provides capability, not authority.
```

Tools cannot:

- decide architecture
- expand task scope
- bypass risk levels
- bypass permission boundaries
- write production data without confirmation

## Registration

Every MCP server must be registered in `ai/tools/registry.md` with trust level, capabilities, data classification, and confirmation requirements.
