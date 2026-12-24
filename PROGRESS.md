# Progress

Resume point for a new session. Read this, then `docs/SCOPE.md`, `docs/DECISIONS.md`
and `docs/ERPNEXT_FACTS.md`.

## Current phase: 1 (Plan and discovery) done, apart from items waiting on the author

| Item | Status |
|---|---|
| Environment check | Done: `docs/ENVIRONMENT.md`. Laptop cannot run ERPNext; author chose Codespaces. |
| Prior art | Done: `docs/PRIOR_ART.md` |
| Discovery questions | Done: `docs/DISCOVERY.md` (answers blank, author to fill) |
| Scope + assumptions | Done: `docs/SCOPE.md` (A1 confirmed, A2-A5 partly, rest unconfirmed) |
| ERPNext running | Done in codespace: erpnext 16.64.0, frappe 16.68.0, all containers up |
| Field names verified | Done: `docs/ERPNEXT_FACTS.md` (meta only; behaviour NOT RUN) |
| LLM choice | Gemini API free tier, `gemini-3.8-flash`, budget 0 (DECISIONS D4). No calls made yet. |

## How to work with the codespace
- Private repo: `AfraazUlHaque/erp-exception-agent`. Codespace: `erp-agent-694gq677w95v34664`
  (`basicLinux32gb`, 2 cores, 8 GB). Stop it when idle: `gh codespace stop -c <name>`.
- Sync local commits: `scripts/sync_codespace.sh <name>` (git bundle; SSH sessions have no GitHub token).
- Start ERPNext: `erp/start.sh` inside the codespace. ERPNext is on port 8080 (private).
- Wrap every `gh codespace ssh` poll in `timeout`: a hung session kept the codespace
  awake for about 7 hours once.

## Blocked on the author
1. A Gemini API key from a project with no billing, stored by the author as the Codespaces
   secret `GEMINI_API_KEY` with access to this repo.
2. The free RPM/RPD shown for `gemini-3.8-flash` in the AI Studio rate-limit dashboard.
3. Discovery interview answers (not blocking Phase 2).

## Next (Phase 2: short-quantity slice)
Seed synthetic company, supplier, item, PO, receipt (90 of 100) and invoice (100); create
separate read-only and writer API users; test hold and draft debit note behaviour (A2-A4);
then build intake, investigator, policy, CLI approval, executor, verification and audit log.
Stop at Gate 1.
