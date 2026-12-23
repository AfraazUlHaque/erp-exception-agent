# Progress

Resume point for a new session. Read this, then `docs/SCOPE.md` and `docs/DECISIONS.md`.

## Current phase: 1 (Plan and discovery), partly done

| Item | Status |
|---|---|
| Environment check | Done: `docs/ENVIRONMENT.md`. **ERPNext cannot run on this laptop as is.** |
| Prior art | Done: `docs/PRIOR_ART.md` (all links opened; one failed with 403, marked) |
| Discovery questions | Done: `docs/DISCOVERY.md` (answers blank, author to fill) |
| Scope + assumptions | Done: `docs/SCOPE.md` (12 assumptions, most unconfirmed) |
| Repo skeleton, `.gitignore`, `.env.example` | Done |
| LEARN Phase 1 | Done: `docs/LEARN.md` |
| ERPNext install | NOT RUN: blocked on author's choice of where ERPNext runs |
| LLM calls | NOT RUN: provider, model and budget not set. Budget used: 0 |

## Blocked on the author
1. Settings in section 0 of the brief: LLM_PROVIDER, LLM_MODEL, LLM_BUDGET_TOTAL.
2. Where ERPNext runs (options in the Phase 1 report):
   - A. Install WSL2 + Docker Desktop locally, data on D:, memory capped (system change).
   - B. GitHub Codespaces from a private repo (needs a private push; free quota 120 core-hours/month).
   - C. A rented Linux VM with 8 GB+ RAM (costs money).
3. `.env` with the API key, created by the author.

## Next
After the choice: start ERPNext, record the exact version, verify assumptions A1-A5 in
`docs/SCOPE.md` against the running instance, then begin Phase 2 (short-quantity slice).
