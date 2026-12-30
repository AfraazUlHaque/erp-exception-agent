# ERP Exception Agent

**An agent that will investigate mismatched supplier invoices in ERPNext, explain the cause with checked evidence, and prepare the fix within strict limits.**

**Status: Phase 1, planning and discovery. The agent is not built yet.** All business data in this project is synthetic.

## Planned design

```mermaid
flowchart LR
  A[ERPNext] -->|read-only MCP tools| B[LLM investigator]
  B --> C[Policy engine in code] --> D[Executor] -->|hold, draft, escalate| A
```

- **Nine exception types**, such as short quantity, price difference, duplicate invoice and changed bank details
- **Limited actions:** hold an invoice, draft a debit note or email, request information, escalate. Never a payment
- **Evaluation plan:** 120+ synthetic cases, comparison against simple rules, and attack and crash tests

## Documents

| File | Contents |
|---|---|
| [`docs/SCOPE.md`](docs/SCOPE.md) | Goal, scope and assumptions |
| [`docs/DECISIONS.md`](docs/DECISIONS.md) | Design decisions |
| [`docs/PRIOR_ART.md`](docs/PRIOR_ART.md) | Related work |
| [`docs/ERPNEXT_FACTS.md`](docs/ERPNEXT_FACTS.md) | Verified ERPNext fields |
| [`PROGRESS.md`](PROGRESS.md) | Current state |
