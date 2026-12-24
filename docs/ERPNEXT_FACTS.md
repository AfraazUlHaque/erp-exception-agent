# ERPNext facts verified on the installed instance

Checked 2026-12-24 with `erp/check_meta.py` (reads `frappe.get_meta`, no writes) on the
codespace instance. Versions: **frappe 16.68.0, erpnext 16.64.0**.

"Exists" means the field is in the DocType meta. Behaviour (what ERPNext allows) is
**NOT RUN** yet and is tested in Phase 2.

| DocType | Field | Type | Use in this project |
|---|---|---|---|
| Purchase Invoice | `on_hold` | Check | Hold action |
| Purchase Invoice | `release_date` | Date | Hold action |
| Purchase Invoice | `hold_comment` | Small Text | Hold reason |
| Purchase Invoice | `is_return` | Check | Debit note |
| Purchase Invoice | `return_against` | Link | Debit note points to original invoice |
| Purchase Invoice | `bill_no`, `bill_date` | Data, Date | Supplier invoice number/date (duplicate check) |
| Purchase Invoice | `update_stock` | Check | Must stay off when a Purchase Receipt exists |
| Purchase Invoice Item | `qty`, `received_qty`, `rejected_qty` | **Float** | Matching |
| Purchase Invoice Item | `rate` | Currency | Matching |
| Purchase Invoice Item | `uom`, `stock_uom`, `conversion_factor` | Link, Link, **Float** | UoM conversion |
| Purchase Invoice Item | `purchase_order`, `po_detail`, `purchase_receipt`, `pr_detail` | Link, Data, Link, Data | Line-level links to PO and receipt |
| Supplier | `default_bank_account` | Link | Bank-change detection |
| Custom Field | `unique` | Check | Unique action-ID field (schema supports it) |

Settings on this fresh site:

| Setting | Value | Consequence |
|---|---|---|
| Buying Settings `maintain_same_rate` | 0 | Price differences from PO can be saved, so the price case can exist |
| Buying Settings `maintain_same_rate_action` | Stop | Would block price changes if `maintain_same_rate` were turned on |
| Buying Settings `po_required` / `pr_required` | empty | Invoices without PO or receipt can be created, so "missing receipt" can exist |
| Buying Settings `bill_for_rejected_quantity_in_purchase_invoice` | 1 | Rejected qty can be billed |
| Accounts Settings `over_billing_allowance` | 0.0 | Over-billing behaviour to be tested in Phase 2 |
| Stock Settings `over_delivery_receipt_allowance` | 0.0 | |

**Design consequence:** quantities and conversion factors are `Float` in ERPNext and come
back as JSON numbers. Our code must parse API responses with `Decimal` (e.g.
`json.loads(..., parse_float=Decimal)`) and never do arithmetic on the float values.
