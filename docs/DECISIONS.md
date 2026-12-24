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

## D4 (2026-12-24): LLM = Gemini API free tier, `gemini-3.8-flash`, budget 0
The author asked for a free option and left the choice to me. Checked on 2026-12-24:

| Option | Finding | Verdict |
|---|---|---|
| GitHub Models | Docs say it was fully retired on July 30, 2026 | Not available |
| Groq free plan | Limits page shows 100 requests/day per model (and it is unclear if that table is the free plan) | Too slow: the evaluation needs thousands of calls |
| Local model (Ollama) in the codespace | 2 cores / 8 GB, shared with ERPNext; small models are weak at tool calling | Rejected: slow and weak |
| **Gemini API free tier** | Free input/output tokens for `gemini-3.8-flash`, `gemini-3.6-flash`, `gemini-helium`; function calling and JSON-schema structured output supported | **Chosen** |

Rough call volume (estimate, to be replaced by measured counts): agent ~8 calls per
case, single-prompt baseline 1 call per case; 80 test cases x 3 runs x 9 = ~2,200 calls,
plus dev tuning and 30+ attack tests x 3 runs, so roughly 4,000-5,000 calls in total.

Consequences and limits:
- **Budget is 0.** The API key must come from a Google Cloud project with **no billing
  enabled**, so no call can be charged. Enabling billing needs the author's approval.
- **Free-tier content is used by Google to improve its products** (pricing page). This is
  acceptable only because all data is synthetic. Never send real data.
- The per-model free limits (RPM, RPD) are not in the public docs; they are shown per
  project in the AI Studio dashboard. The client enforces its own cap from config
  (`LLM_MAX_REQUESTS_PER_DAY`) and records every call's tokens and latency, so cost and
  time per case are measured, not assumed.
- Model output is not deterministic and free tiers can change. All responses are recorded
  so CI can replay them without calls.
- The provider sits behind a small adapter interface, so a paid model can be swapped in
  later for comparison without changing the agent.
- The current docs use `from google import genai` and the Interactions API. Package name
  and call style will be checked against the installed SDK before writing the client.

Sources opened: https://aistudio.google.com/docs/pricing,
https://aistudio.google.com/docs/rate-limits, https://aistudio.google.com/docs/function-calling,
https://aistudio.google.com/docs/structured-output,
https://docs.github.com/en/github-models/use-github-models/prototyping-with-ai-models,
https://console.groq.com/docs/rate-limits
