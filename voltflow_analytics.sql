-- =================================================================
-- ⚡ مشروع الأنظمة المؤسسية: منصة VoltFlow لفوترة كبار العملاء ومطابقة الأرصدة
-- (VoltFlow: Smart Enterprise B2B Billing & Automated Bank Reconciliation Engine)
-- إعداد وتصميم: وائل يوسف (Senior Business Analyst & Commercial Auditor)
-- المرجعية: خبرة 18+ عاماً في قطاع الطاقة وإدارة حسابات كبار العملاء والتحصيل
-- =================================================================

CREATE DATABASE IF NOT EXISTS voltflow_db;
USE voltflow_db;

-- 1. جدول كبار العملاء والمصانع والشركات (B2B Key Corporate Clients)
CREATE TABLE IF NOT EXISTS voltflow_clients (
    client_id VARCHAR(50) PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL,
    industry_sector VARCHAR(50) NOT NULL,  -- (Heavy Industrial, Data Centers, Commercial Real Estate, Manufacturing)
    credit_limit DECIMAL(15, 2) NOT NULL,
    payment_terms VARCHAR(20) NOT NULL,    -- (Net 30, Net 45, Net 60)
    assigned_account_manager VARCHAR(50) NOT NULL,
    account_status VARCHAR(20) DEFAULT 'Active' -- (Active, Restricted, Suspended)
);

-- إدراج كبار العملاء الواقعيين
INSERT INTO voltflow_clients (client_id, client_name, industry_sector, credit_limit, payment_terms, assigned_account_manager, account_status) VALUES
('CLT_801', 'Ezz Steel Complex (مجمع حديد عز للصناعة)', 'Heavy Industrial', 25000000.00, 'Net 30', 'Wael Yousef', 'Active'),
('CLT_802', 'Telecom Egypt Data Center (مركز بيانات المصرية للاتصالات)', 'Data Centers', 15000000.00, 'Net 45', 'Wael Yousef', 'Active'),
('CLT_803', 'Mall of Arabia Commercial Hub (مول العرب التجاري)', 'Commercial Real Estate', 10000000.00, 'Net 30', 'Wael Yousef', 'Active'),
('CLT_804', 'Suez Cement Plant (مصنع أسمنت السويس)', 'Manufacturing', 18000000.00, 'Net 60', 'Wael Yousef', 'Active'),
('CLT_805', 'Ceramica Cleopatra Industrial (مجمع كليوباترا للصناعة)', 'Manufacturing', 12000000.00, 'Net 30', 'Wael Yousef', 'Active');

-- 2. جدول فواتير الاستهلاك الشهري والقدرة المتعاقد عليها (Enterprise Monthly Invoices)
CREATE TABLE IF NOT EXISTS voltflow_invoices (
    invoice_id VARCHAR(50) PRIMARY KEY,
    client_id VARCHAR(50) NOT NULL,
    billing_month DATE NOT NULL,
    consumption_mwh DECIMAL(12, 2) NOT NULL,    -- استهلاك الميجاوات/ساعة
    peak_demand_kw DECIMAL(12, 2) NOT NULL,     -- أقصى حمل ذروة بالكيلووات
    power_factor DECIMAL(4, 2) NOT NULL,        -- معامل القدرة الكهربائية
    power_factor_penalty DECIMAL(12, 2) DEFAULT 0.00, -- غرامة انخفاض معامل القدرة
    subtotal_amount DECIMAL(15, 2) NOT NULL,
    vat_tax DECIMAL(15, 2) NOT NULL,            -- ضريبة القيمة المضافة 14%
    total_invoice_amount DECIMAL(15, 2) NOT NULL,
    due_date DATE NOT NULL,
    payment_status VARCHAR(30) NOT NULL,        -- (Paid, Partially Paid, Overdue, Disputed)
    FOREIGN KEY (client_id) REFERENCES voltflow_clients(client_id)
);

-- إدراج فواتير واقعية لكبار العملاء
INSERT INTO voltflow_invoices (invoice_id, client_id, billing_month, consumption_mwh, peak_demand_kw, power_factor, power_factor_penalty, subtotal_amount, vat_tax, total_invoice_amount, due_date, payment_status) VALUES
('INV_2026_0801', 'CLT_801', '2026-07-01', 4800.00, 12500.00, 0.94, 0.00, 7200000.00, 1008000.00, 8208000.00, '2026-08-15', 'Paid'),
('INV_2026_0802', 'CLT_802', '2026-07-01', 2900.00, 8200.00, 0.96, 0.00, 4350000.00, 609000.00, 4959000.00, '2026-08-30', 'Paid'),
('INV_2026_0803', 'CLT_803', '2026-07-01', 1850.00, 5400.00, 0.88, 75000.00, 2850000.00, 399000.00, 3324000.00, '2026-08-15', 'Partially Paid'),
('INV_2026_0804', 'CLT_804', '2026-06-01', 3900.00, 11000.00, 0.86, 120000.00, 5970000.00, 8358000.00, 6925800.00, '2026-07-30', 'Overdue'),
('INV_2026_0805', 'CLT_805', '2026-05-01', 2400.00, 7100.00, 0.89, 45000.00, 3645000.00, 510300.00, 4200300.00, '2026-06-15', 'Overdue');

-- 3. جدول التحويلات البنكية والمطابقة الآلية (Bank Payments & Reconciliation Logs)
CREATE TABLE IF NOT EXISTS voltflow_payments (
    payment_id VARCHAR(50) PRIMARY KEY,
    invoice_id VARCHAR(50) NOT NULL,
    bank_swift_ref VARCHAR(100) NOT NULL,
    payment_date DATE NOT NULL,
    paid_amount DECIMAL(15, 2) NOT NULL,
    bank_name VARCHAR(50) NOT NULL,             -- (CIB, NBE, Banque Misr, QNB)
    reconciliation_status VARCHAR(30) NOT NULL, -- (Auto-Matched 100%, Partial Match, Variance Pending)
    variance_amount DECIMAL(12, 2) DEFAULT 0.00,
    FOREIGN KEY (invoice_id) REFERENCES voltflow_invoices(invoice_id)
);

-- إدراج سجلات سداد ومطابقة بنكية
INSERT INTO voltflow_payments (payment_id, invoice_id, bank_swift_ref, payment_date, paid_amount, bank_name, reconciliation_status, variance_amount) VALUES
('PAY_501', 'INV_2026_0801', 'SWIFT_CIB_8839201', '2026-08-12', 8208000.00, 'CIB', 'Auto-Matched 100%', 0.00),
('PAY_502', 'INV_2026_0802', 'SWIFT_NBE_4910293', '2026-08-25', 4959000.00, 'NBE', 'Auto-Matched 100%', 0.00),
('PAY_503', 'INV_2026_0803', 'SWIFT_MISR_119283', '2026-08-14', 2000000.00, 'Banque Misr', 'Partial Match', 1324000.00);

-- =================================================================
-- 📊 استعلامات ومناظير التحليل الرقابي وإدارة الديون لمحلل الأعمال
-- =================================================================

-- منظر 1: محرك أعمار الديون والمبالغ المتأخرة (Accounts Receivable AR Aging Analysis)
CREATE OR REPLACE VIEW v_voltflow_ar_aging_buckets AS
SELECT 
    c.client_id,
    c.client_name,
    c.industry_sector,
    i.invoice_id,
    i.total_invoice_amount,
    COALESCE(SUM(p.paid_amount), 0.00) AS total_collected_amount,
    (i.total_invoice_amount - COALESCE(SUM(p.paid_amount), 0.00)) AS outstanding_balance,
    DATEDIFF(CURRENT_DATE(), i.due_date) AS days_past_due,
    CASE 
        WHEN DATEDIFF(CURRENT_DATE(), i.due_date) <= 0 THEN 'Current (Not Due Yet)'
        WHEN DATEDIFF(CURRENT_DATE(), i.due_date) BETWEEN 1 AND 30 THEN '1-30 Days Overdue'
        WHEN DATEDIFF(CURRENT_DATE(), i.due_date) BETWEEN 31 AND 60 THEN '31-60 Days Overdue'
        WHEN DATEDIFF(CURRENT_DATE(), i.due_date) BETWEEN 61 AND 90 THEN '61-90 Days Overdue'
        ELSE '90+ Days Critical Bad Debt Risk'
    END AS aging_bucket,
    i.payment_status
FROM voltflow_invoices i
JOIN voltflow_clients c ON c.client_id = i.client_id
LEFT JOIN voltflow_payments p ON p.invoice_id = i.invoice_id
WHERE i.payment_status != 'Paid'
GROUP BY i.invoice_id, c.client_id, c.client_name, c.industry_sector, i.total_invoice_amount, i.due_date, i.payment_status;

-- منظر 2: مؤشرات كفاءة التحصيل والتدفقات النقدية (Collection Efficiency & Billing Summary)
CREATE OR REPLACE VIEW v_voltflow_collection_kpi_summary AS
SELECT 
    ROUND(SUM(total_invoice_amount), 2) AS total_billed_revenue,
    ROUND(
        (SELECT SUM(paid_amount) FROM voltflow_payments), 2
    ) AS total_cash_collected,
    ROUND(
        SUM(total_invoice_amount) - (SELECT SUM(paid_amount) FROM voltflow_payments), 2
    ) AS total_ar_outstanding,
    ROUND(
        ((SELECT SUM(paid_amount) FROM voltflow_payments) / SUM(total_invoice_amount)) * 100, 2
    ) AS collection_efficiency_index_cei_pct
FROM voltflow_invoices;
