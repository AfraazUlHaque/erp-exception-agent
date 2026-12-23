# Decisions

Changes from the suggested stack, and other choices, with reasons.

## D1 (2026-12-24): Target ERPNext v16
`frappe_docker` `pwd.yml` currently pins `frappe/erpnext:v16.64.0`. v16 is the current major
line. The exact tag used will be recorded once ERPNext is running, and all field names will
be checked against that instance.

## D2 (2026-12-24): MCP Python SDK v2 (`mcp` 2.4.1 on PyPI, released 2026-12-23)
The current README uses `from mcp.server import MCPServer` with `@mcp.tool()` and type-hinted
functions. Older tutorials use `FastMCP`; we follow the installed version, not memory.
Pin the version in `pyproject.toml` because 2.4.1 is one day old.

## D3 (pending): Where ERPNext runs
The laptop cannot run it as is (see `ENVIRONMENT.md`). Waiting for the author to choose.
