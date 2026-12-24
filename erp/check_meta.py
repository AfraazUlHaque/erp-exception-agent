# Prints installed versions and the real field names/types this project relies on.
# Run inside the backend container: echo "exec(open('/tmp/check_meta.py').read())" | bench --site frontend console
import frappe, json, frappe.utils.change_log
print("VERSIONS", json.dumps({k: v["version"] for k, v in frappe.utils.change_log.get_versions().items()}))
for dt, names in {
    "Purchase Invoice": ["on_hold","release_date","hold_comment","is_return","return_against","bill_no","bill_date","update_stock","supplier","grand_total","docstatus"],
    "Purchase Invoice Item": ["qty","received_qty","rejected_qty","rate","uom","stock_uom","conversion_factor","purchase_order","po_detail","purchase_receipt","pr_detail"],
    "Supplier": ["default_bank_account"],
    "Custom Field": ["unique","fieldtype","dt","fieldname","read_only","no_copy"],
}.items():
    m = frappe.get_meta(dt)
    print(dt, json.dumps({n: (m.get_field(n).fieldtype if m.get_field(n) else None) for n in names}))
for s, f in [("Buying Settings","maintain_same_rate"),("Buying Settings","maintain_same_rate_action"),("Buying Settings","po_required"),("Buying Settings","pr_required"),("Buying Settings","bill_for_rejected_quantity_in_purchase_invoice"),("Accounts Settings","over_billing_allowance"),("Stock Settings","over_delivery_receipt_allowance")]:
    m = frappe.get_meta(s); fld = m.get_field(f)
    print("SETTING", s, f, fld.fieldtype if fld else None, repr(frappe.db.get_single_value(s, f)) if fld else "")
