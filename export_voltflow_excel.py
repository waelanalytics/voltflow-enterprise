import pymysql
import json
import openpyxl
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side

def export_voltflow_excel():
    with open('config.json', 'r', encoding='utf-8') as f:
        cfg = json.load(f)['db']
    cfg['database'] = 'voltflow_db'
    
    conn = pymysql.connect(**cfg)
    cur = conn.cursor(pymysql.cursors.DictCursor)
    
    # 1. Fetch Invoices and Clients joined
    cur.execute("""
    SELECT 
        i.invoice_id, c.client_name, c.industry_sector, c.credit_limit, c.payment_terms,
        i.billing_month, i.consumption_mwh, i.peak_demand_kw, i.power_factor, i.power_factor_penalty,
        i.total_invoice_amount, i.due_date, i.payment_status
    FROM voltflow_invoices i
    JOIN voltflow_clients c ON c.client_id = i.client_id
    ORDER BY i.billing_month DESC;
    """)
    invoices = cur.fetchall()
    
    # 2. Fetch Payments
    cur.execute("SELECT payment_id, invoice_id, bank_swift_ref, payment_date, paid_amount, bank_name, reconciliation_status, variance_amount FROM voltflow_payments;")
    payments = cur.fetchall()
    
    wb = openpyxl.Workbook()
    
    # Tab 1: Invoices
    ws1 = wb.active
    ws1.title = "B2B_Invoices"
    headers1 = [
        "Invoice ID", "Client Name", "Sector", "Credit Limit (EGP)", "Terms", 
        "Billing Month", "Consumption (MWh)", "Peak Demand (kW)", "Power Factor", 
        "PF Penalty (EGP)", "Total Invoice (EGP)", "Due Date", "Payment Status"
    ]
    
    header_fill = PatternFill(start_color="0D47A1", end_color="0D47A1", fill_type="solid")
    header_font = Font(name="Calibri", size=11, bold=True, color="FFFFFF")
    thin_border = Border(left=Side(style='thin', color='D0D0D0'), right=Side(style='thin', color='D0D0D0'), top=Side(style='thin', color='D0D0D0'), bottom=Side(style='thin', color='D0D0D0'))
    
    ws1.append(headers1)
    for cell in ws1[1]:
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal="center", vertical="center")
        
    for inv in invoices:
        ws1.append([
            inv['invoice_id'], inv['client_name'], inv['industry_sector'], float(inv['credit_limit']), inv['payment_terms'],
            str(inv['billing_month']), float(inv['consumption_mwh']), float(inv['peak_demand_kw']), float(inv['power_factor']),
            float(inv['power_factor_penalty']), float(inv['total_invoice_amount']), str(inv['due_date']), inv['payment_status']
        ])
        
    for row in ws1.iter_rows(min_row=2, max_row=ws1.max_row, min_col=1, max_col=ws1.max_column):
        for cell in row:
            cell.border = thin_border
            cell.alignment = Alignment(vertical="center")
            
    for col in ws1.columns:
        max_len = max(len(str(cell.value or '')) for cell in col)
        col_letter = openpyxl.utils.get_column_letter(col[0].column)
        ws1.column_dimensions[col_letter].width = max(max_len + 3, 14)
        
    # Tab 2: Bank Payments
    ws2 = wb.create_sheet(title="Bank_Reconciliation")
    headers2 = ["Payment ID", "Invoice ID", "SWIFT Ref", "Payment Date", "Paid Amount (EGP)", "Bank", "Reconciliation Status", "Variance (EGP)"]
    ws2.append(headers2)
    for cell in ws2[1]:
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal="center", vertical="center")
        
    for p in payments:
        ws2.append([
            p['payment_id'], p['invoice_id'], p['bank_swift_ref'], str(p['payment_date']),
            float(p['paid_amount']), p['bank_name'], p['reconciliation_status'], float(p['variance_amount'])
        ])
        
    for row in ws2.iter_rows(min_row=2, max_row=ws2.max_row, min_col=1, max_col=ws2.max_column):
        for cell in row:
            cell.border = thin_border
            cell.alignment = Alignment(vertical="center")
            
    for col in ws2.columns:
        max_len = max(len(str(cell.value or '')) for cell in col)
        col_letter = openpyxl.utils.get_column_letter(col[0].column)
        ws2.column_dimensions[col_letter].width = max(max_len + 3, 14)
        
    excel_path = r"d:\Kolomotah_Project\voltflow_enterprise\voltflow_billing_data.xlsx"
    wb.save(excel_path)
    print("SUCCESS_VOLTFLOW_EXCEL_SAVED:", excel_path)

if __name__ == '__main__':
    export_voltflow_excel()
