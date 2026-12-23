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

## D3a (superseded by D3): Where ERPNext runs
The laptop cannot run it as is (see `ENVIRONMENT.md`). Waiting for the author to choose.

## D3 (2026-12-24): ERPNext runs in GitHub Codespaces (author's choice)
The laptop has 5.9 GB RAM, 2.1 GB free on C: and no Docker/WSL. The author chose
Codespaces over a local WSL2 install or a paid VM. Consequences:
- The repo lives in a **private** GitHub repo (pushing it is what Codespaces needs).
- `.devcontainer/devcontainer.json` asks for at least 2 cores / 8 GB / 32 GB disk and uses
  the `docker-in-docker:4` feature to run the frappe_docker compose stack inside.
- Free quota (GitHub Free): 120 core-hours and 15 GB-month storage per month. A 2-core
  machine uses 2 core-hours per hour. Default idle timeout is 30 minutes.
- Secrets (LLM key, ERP keys) go in Codespaces account secrets, which appear as
  environment variables, or in a `.env` the author creates inside the codespace.
- Port 8080 stays private (never set to public).
- RAM per machine type is not stated on the GitHub pages read; it will be recorded from
  the live machine once the codespace exists.
