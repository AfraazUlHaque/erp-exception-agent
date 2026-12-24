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

## Update 2026-12-24: GitHub Codespaces (author's choice, see DECISIONS D3)

Measured inside the codespace (not taken from docs):

| Item | Value |
|---|---|
| Machine type | `basicLinux32gb`: 2 cores, 8 GB RAM, 32 GB disk (from the Codespaces machines API) |
| OS | Debian GNU/Linux 13 (trixie), base image `mcr.microsoft.com/devcontainers/python:3.12` |
| Docker | Engine 29.10.2 (Docker CE via `docker-in-docker:4` with `moby: false`), Compose v5.8.1 |
| Python / Node | 3.12.16 / v26.15.1 |
| frappe_docker | commit `a65dfa2b26ba2cf1d6ea99a0af158a9519d9ee1d`, `pwd.yml` pins `frappe/erpnext:v16.64.0` |

Problems hit while setting up, and their causes:
1. `docker-in-docker` failed with its default `moby: true` on this base image; the
   feature's own error said to set `"moby": false`. Codespaces then silently fell back to
   an Alpine recovery container without Docker.
2. The base image has no SSH server, so `gh codespace ssh` failed. Fixed with the
   `sshd:1` feature, as GitHub's docs say for non-default images.
3. SSH sessions get no GitHub token, so `git pull` fails there. Instead of handling a
   token, `scripts/sync_codespace.sh` copies a git bundle and fast-forwards from it.
4. First `docker compose up` failed with "no space left on device" after about 6 hours.
   Cause, from the log: 8 services share `frappe/erpnext:v16.64.0` (1.52 GB compressed),
   and each ERPNext layer was pulled 8 times in parallel ("Pulling fs layer" x8 per layer),
   filling the 32 GB disk. Fix: `erp/start.sh` pulls each distinct image once, then runs
   `up --pull never`. A hung `gh codespace ssh` poll from this machine also kept the
   codespace from idling out for about 7 hours (about 14 core-hours of free quota used).
   Polls now run under `timeout`.
