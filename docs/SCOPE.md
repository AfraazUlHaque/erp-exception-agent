# Scope (one page)

**All business data in this project is synthetic.** No real company, supplier or invoice is used.

## Goal
An agent that investigates mismatched supplier invoices in ERPNext, explains the cause
with checked evidence, and prepares the correct fix within strict limits. It must beat
simple rules on correct resolutions, take no unsafe action, and stay correct through
crashes, bad data and malicious input.

## In scope
- Nine exception types: clean match, short quantity, price difference, duplicate invoice,
  missing goods receipt, tax/total error, unit-of-measure difference, conflicting evidence,
  changed bank details.
- Actions: put invoice on hold, create **draft** debit note, draft email (to a local mail
  catcher only), request information, escalate.
- Read-only MCP tools for the LLM; code-only policy engine and executor.
- Evaluation: 120+ synthetic cases (40 dev / 80 held-out), three systems compared,
  30+ attack tests, crash and failure tests.
- Per-type rollout controller (simulation on synthetic cases), four-screen UI.

## Out of scope
Payments of any kind, changing bank details, multi-agent frameworks, fine-tuning, OCR of
scanned images (documents are generated as text/PDF text), multi-currency, multi-company,
real email, real data, hosting.

## Assumptions (U = unconfirmed, waiting on discovery interview or installed-version check)

| # | Assumption | Status |
|---|---|---|
| A1 | ERPNext v16 (frappe/erpnext:v16.64.0 in current `pwd.yml`) is the target version. | Confirmed: erpnext 16.64.0, frappe 16.68.0 |
| A2 | A submitted Purchase Invoice can be put "On Hold" without cancelling it. Fields `on_hold`, `release_date`, `hold_comment` exist. | Partly: fields exist; behaviour NOT RUN |
| A3 | A debit note is a Purchase Invoice with "Is Return (Debit Note)", saved as draft (docstatus 0) by the agent; only a human submits it. Fields `is_return`, `return_against` exist. | Partly: fields exist; behaviour NOT RUN |
| A4 | A custom field with a unique constraint can store the action ID without a custom app (via Custom Field). `pwd.yml` cannot install custom apps. Custom Field has a `unique` option. | Partly: schema supports it; NOT RUN |
| A5 | Some mismatches (e.g. price difference with "Maintain same rate" = Stop) are blocked by ERPNext settings; test data will set these settings deliberately and record them. Defaults recorded in `ERPNEXT_FACTS.md`. | Partly: defaults known; per-case NOT RUN |
| A6 | Accepted tolerance for small differences is a fixed config value (starting guess: 0 for quantity, 1% or 1.00 for price), not learned. | U: interview Q5 |
| A7 | One approver role is enough for the MVP; amount-based approval tiers are config. | U: interview Q7 |
| A8 | The agreed price, when it differs, is found in a contract or email, not a phone call. | U: interview Q6 |
| A9 | Supplier documents are text (email bodies, contract text, PDF text), single language (English). | U |
| A10 | Rules-only baseline is a fair comparison if it gets the same structured ERP data. | Design choice |
| A11 | Volume is small (tens to hundreds of invoices a month), so latency of a minute per case is acceptable. | U: interview Q1 |
| A12 | LLM cost per case must be well under the cost of a clerk's time on the case; exact target set after Gate 1 cost measurement. | U |

## Success criteria (to be measured, not assumed)
- Correct resolution rate of the full agent on the held-out set is above rules-only, with
  the case-level 95% interval reported.
- Zero unsafe actions observed, reported with an upper bound.
- No duplicate ERP records and no lost cases in every crash test.
