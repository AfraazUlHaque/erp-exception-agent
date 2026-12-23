# Environment check (Phase 1)

Checked on 2026-12-24 by script (PowerShell `Get-CimInstance`, `--version` calls).

| Item | Found | Needed for ERPNext in Docker |
|---|---|---|
| OS | Windows 11 Home Single Language 10.0.26200 | Docker Desktop needs WSL2 on Home edition |
| RAM | 5.9 GB total, ~0.5 GB free at check time | Docker commonly given at least 4 GB (secondary source, not confirmed in official README) |
| CPU | AMD Ryzen 5 3450U, 4 cores / 8 threads, virtualization enabled in firmware | OK |
| Disk C: | 2.1 GB free | Docker Desktop installs to C:; WSL disk defaults to C: |
| Disk D: / E: | 448.9 GB / 460.9 GB free | Plenty, if Docker data is relocated |
| Docker | Not installed | Required |
| WSL | Not installed | Required by Docker Desktop on Home |
| git | 2.53.0 | OK |
| Python | 3.11.9 (`python`), 3.14.3 (`py`) | MCP SDK requires Python >= 3.11: OK |
| Node / npm | v24.13.1 / 11.8.0 | OK for the React UI |
| uv | Not installed | Optional |

## What ERPNext in Docker actually runs

From the official `frappe_docker` `pwd.yml` (read 2026-12-24):
image `frappe/erpnext:v16.64.0` for 8 services (backend, configurator, create-site,
frontend, queue-long, queue-short, scheduler, websocket), plus `mariadb:11.8` and two
`redis:6.2-alpine`. That is 11 containers. The README calls it a "disposable demo
environment (non-production)" and says custom apps cannot be installed in it.

## Verdict

**This machine cannot run ERPNext in Docker reliably as it is.** Three blockers:
1. No Docker and no WSL; installing them is a system change that needs the owner's approval.
2. 2.1 GB free on C: is not enough for Docker Desktop + WSL + images without relocating data.
3. 5.9 GB RAM shared with Windows, the browser and this app leaves roughly 3 GB for
   11 containers, which is below the commonly cited 4 GB and will swap heavily.

Options are listed in `PROGRESS.md` and in the Phase 1 report. Nothing was installed.

Sources opened:
- https://raw.githubusercontent.com/frappe/frappe_docker/main/README.md
- https://raw.githubusercontent.com/frappe/frappe_docker/main/pwd.yml
- https://github.com/frappe/erpnext/releases
