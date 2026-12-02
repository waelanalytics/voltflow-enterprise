# ⚡ VoltFlow Enterprise — Smart B2B Utility Billing & Automated Bank Reconciliation

**Architected by:** Wael Yousef Fathy (`waelanalytics`) | *Business Analyst & Data Analyst*  
**Methodology:** BABOK v3 • Agile Scrum (Jira + Gherkin) • BPMN 2.0 • SQL + Power BI

---

## 📌 Executive Summary
**VoltFlow Enterprise** is an end-to-end Business Analysis & Data Engineering case study addressing major **Order-to-Cash (O2C)** and Accounts Receivable challenges for large industrial electricity consumers (Steel, Cement, Data Centers, Mega-Malls).

### 🔴 Problem Statement (AS-IS)
* **12.5M EGP** in overdue Accounts Receivable (AR) due to manual credit-term monitoring.
* **10–15 days/month** spent on manual Excel matching of bank SWIFT transfers with open invoices.
* **54.9%** Collection Efficiency Index (CEI) with recurring billing disputes and missed Power Factor penalties.

### 🟢 Target Solution & Business Impact (TO-BE)
* **Automated AR Aging Engine (SQL):** Real-time bucket classification (`Current`, `1-30`, `31-60`, `61-90`, `90+ Days Critical`).
* **Automated SWIFT Bank Matching:** Reduces reconciliation cycle time from **15 days to <30 seconds**.
* **Executive Dark-UI Dashboard (Power BI):** Live visibility lifting Collection Efficiency Index (CEI) above **85%**.

---

## 📂 Repository Contents

| File | Description |
| :--- | :--- |
| [`BRD_VoltFlow_Enterprise_Billing.md`](BRD_VoltFlow_Enterprise_Billing.md) | Full Business Requirements Document (Problem Statement, SMART Goals, BPMN O2C Flows, Jira User Stories, Gherkin AC). |
| [`voltflow_analytics.sql`](voltflow_analytics.sql) | Database schema `voltflow_db` + analytical views (`v_voltflow_ar_aging_buckets`, `v_voltflow_collection_kpi_summary`). |
| [`export_voltflow_excel.py`](export_voltflow_excel.py) | Python automation script generating structured billing & reconciliation spreadsheets. |
| [`voltflow_billing_data.xlsx`](voltflow_billing_data.xlsx) | Structured dataset feeding the Power BI analytics layer. |
| [`voltflow.pbix`](voltflow.pbix) | Interactive Power BI report file. |
| [`VOLTFLOW_MASTER_BLUEPRINT.md`](VOLTFLOW_MASTER_BLUEPRINT.md) | Architectural blueprint & interview pitch. |

---

## 🖥️ Executive Dashboard Preview
![VoltFlow Billing Dashboard](voltflow_billing_dashboard.jpg)
