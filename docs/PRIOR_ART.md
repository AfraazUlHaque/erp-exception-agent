# Prior art

Survey done 2026-12-24. Every link below was opened, except where marked FAILED.
Vendor numbers are vendor claims, not independent data, and are not reused anywhere in
this project.

## Commercial and cloud AP exception agents

| Source | What it does (mechanism) | Human control | Notes |
|---|---|---|---|
| [AWS: Agentic AI to manage ERP exceptions (SAP RISE)](https://docs.aws.amazon.com/sap/latest/general/rise-agenticai-erpexceptions.html) | Unmatched three-way-match invoices go to an agent that researches the correct PO number. | Exceptions user reviews findings and approves before the agent processes. | Audit is asserted ("guardian agent"), not described. No detection logic or numbers. |
| [Sage Intacct 2026 R2: intelligent 3-way matching](https://www.intacct.com/ia/docs/en_GB/releasenotes/2026/2026_Release_2/Purchasing/2026-R2-intelligent-3-way-matching-automation.htm) | AI matches invoice lines to PO and receipt lines, flags quantity and price differences, applies tolerance thresholds. | User edits lines or posts exceptions. Nothing automatic beyond flagging. | Most concrete mechanism found. Matching only, no investigation of causes. |
| [Medius blog](https://www.medius.com/blog/ai-ap-automation-invoice-exception-handling/) | Three-way matching; AI "evaluates the context"; minor price or early-delivery exceptions may auto-resolve from history or thresholds. | Described only generally. | Marketing article. No numbers. |
| [Tungsten Automation blog](https://www.tungstenautomation.com/blog/ai-agents-for-accounts-payable-automation) | Agents resolve small variances in tolerance, re-match when a receipt updates, draft vendor queries, escalate above a risk threshold. | Bank-detail changes always go to a human; humans keep payment release. | Numbers cited are third-party benchmarks (Ardent Partners), not Tungsten results. |
| [Peakflo blog](https://peakflo.co/blog/three-way-matching-exceptions-ai-solutions) | Checks PO, receipt and invoice against emails, contracts and ASNs; confidence score routes auto vs. human. | Value-based approval routing. | Page contradicts itself on thresholds. Headline numbers are unverified vendor claims. Page was partly read via summary. |
| [ChatFin blog](https://chatfin.ai/blog/how-ai-agents-resolve-three-way-match-mismatches/) | Reads PO, receipt and invoice together, explains differences (partial receipt, rounding, UoM), proposes a fix with confidence. | Every change is a payload a person approves before it posts. | Keeps prompt, response and prepared entry for audit. No measured results. |

## ERPNext

| Source | Finding |
|---|---|
| [ERPNext docs: Purchase Invoice](https://docs.frappe.io/erpnext/purchase-invoice) | Built-in "On Hold" (blocks payment selection until released) and "Is Return (Debit Note)" / **Create > Return / Debit Note**. These are the primitives the executor will use. |
| [ERPNext docs: Buying Settings](https://docs.frappe.io/erpnext/buying-settings) | Built-in controls: "Maintain same rate throughout the purchase cycle" (Stop / Warn), "Is Purchase Order required…", "Is Purchase Receipt required…", "Bill for rejected quantity in Purchase Invoice". These are rule-based prevention, not investigation. |
| [Frappe forum: Three-way matching in ERPNext](https://discuss.frappe.io/t/three-way-matching-in-erpnext/47767) | **FAILED** (HTTP 403). Not used. |
| Web search for a dedicated ERPNext three-way-match / AP-agent app | None found in one search. This is weak evidence of absence, not proof. |

## What is and is not different here

**Not new:**
- The pattern "deterministic matching finds the exception, AI explains it, a human approves"
  appears in AWS, Tungsten and ChatFin descriptions.
- Always escalating bank-detail changes is already standard (Tungsten says so explicitly).
- Tolerance thresholds and confidence routing are standard (Sage, Peakflo).

**Different, and worth showing:**
1. **Open and measured.** None of the sources publishes an evaluation with a rules-only
   baseline, held-out cases, confidence intervals and unsafe-action rate. This project does.
2. **Hard separation of write access.** The LLM process holds no ERP write credentials;
   a code-only policy engine and executor sit between it and the ERP. The vendor pages
   describe approval but not credential separation.
3. **Evidence checked by code.** Every claim must cite an ERP record or document passage,
   and code checks the reference exists and quoted values match.
4. **Per-exception-type rollout** with automatic demotion on an unsafe action.
5. **Adversarial and crash testing** (prompt injection in invoices, fake approvals, kill
   between write and save) reported as results, not assertions.
6. **ERPNext**, which none of the commercial sources targets.

**Honest limits of the difference:** commercial tools have real customer data, OCR,
supplier networks and years of tuning. This project uses synthetic data only and will
not show real-world accuracy.
