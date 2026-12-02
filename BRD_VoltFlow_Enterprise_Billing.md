# وثيقة متطلبات الأعمال وهندسة منظومة الفوترة والمطابقة البنكية (Enterprise BRD)
## (Business Requirements Document: VoltFlow Smart B2B Billing, AR Aging & Automated Bank Reconciliation)

**المؤسسة:** منصة VoltFlow لحلول فوترة الطاقة والشبكات الذكية لكبار المشتركين (Smart Utility & B2B SaaS)  
**إعداد وتصميم:** وائل يوسف (Senior Business Analyst & Commercial Auditor)  
**المرجعية الواقعية:** خبرة 18+ عاماً في قطاع الكهرباء وإدارة حسابات كبار العملاء والتحصيل المالي  
**المنهجية:** Agile Scrum + BABOK V3  
**الإصدار:** V1.0  
**التاريخ:** سبتمبر 2026  

---

## 📌 1. مبررات المشروع وبيان المشكلة (Executive Problem Statement)

### 🔴 الموقف التشغيلي السابق (AS-IS Disconnect):
* واجهت المؤسسة تعقيدات وتأخيرات حادة في دورة الفوترة والتحصيل (**Order-to-Cash Cycle**) لكبار المشتركين والمصانع كثيفة الاستهلاك (حديد، أسمنت، مراكز بيانات):
  1. **تراكم مديونيات متأخرة (Accounts Receivable AR):** بلغت أكثر من **12.5 مليون جنيه** بسبب غياب الرقابة التلقائية على فترات السداد (Credit Terms).
  2. **بطء وتأخر المطابقة البنكية (Manual Bank Reconciliation):** قيام المحاسبين بمطابقة إشعارات التحويلات البنكية (SWIFT Receipts) يدوياً مع الفواتير على دفاتر إكسل، مما كان يستغرق من **10 إلى 15 يوماً** شهرياً، متسبباً في أخطاء تسوية وظهور ديون غير حقيقية أو إغفال غرامات انخفاض معامل القدرة (Power Factor Penalties).
  3. **انخفاض مؤشر كفاءة التحصيل (Collection Efficiency Index - CEI):** إلى **54.9%** فقط!

---

## 🎯 2. الأهداف الاستراتيجية الذكية للمشروع (SMART Objectives)

1. رفع مؤشر كفاءة التحصيل (CEI) من **54.9% إلى أكثر من 85%** خلال أول ربعين ماليين.
2. تقليص زمن المطابقة البنكية الفورية (**Automated Reconciliation**) من **15 يوماً إلى أقل من 30 ثانية** فور ورود إشعار السويفت البنكي.
3. خفض الديون الحرجة المتأخرة لأكثر من 90 يوماً (**90+ Days Critical Bad Debt**) بنسبة **60%** عبر محرك إنذارات متصاعد آلياً.

---

## 📐 3. مقارنة مسارات دورة الإيراد والتحصيل (BPMN Order-to-Cash O2C)

### 🔴 مسار الفوترة والمطابقة اليدوي السابق (AS-IS Manual Flow):
```mermaid
graph TD
    A[قراءة عدادات كبار العملاء يدوياً] --> B[إصدار فواتير ورقية ومحاسبة يدوية بطيئة]
    B --> C[العميل يحول المبلغ للبنك]
    C --> D[إشعار التحويل البنكي يظل معلقاً 15 يوماً في انتظار المراجعة اليدوية ⏳]
    D --> E[أخطاء في تسوية الرصيد وظهور مديونيات خاطئة ونزاعات تجارية ❌]
```

### 🟢 مسار الفوترة الرقمية والمطابقة الذكية المقترح (TO-BE Automated Engine):
```mermaid
graph TD
    A[قراءات رقمية لحظية Smart Grid Meters] --> B[محرك الفوترة الآلي: حساب الاستهلاك + غرامات معامل القدرة]
    B --> C[إصدار فاتورة إلكترونية معتمدة وإرسالها لبوابة العميل الرقمية فوراً]
    C --> D[العميل يسدد عبر التحويل البنكي SWIFT / ACH]
    D --> E[محرك المطابقة الآلي n8n Matching Engine: مطابقة رقم الفاتورة والمرجع البنكي آلياً]
    E --> F{هل المبلغ متطابق 100%؟}
    F -- نعم --> G[تسوية الفاتورة فوراً وإرسال إشعار مخالصة وإبراء ذمة للعميل ✅]
    F -- دفع جزئي أو اختلاف --> H[قيد المبلغ كتحصيل جزئي وتوجيه الفارق لحساب التسويات وتحديث الداشبورد]
```

---

## ⚡ 4. تذاكر جيرا وقصص المستخدم بنظام أجايل (Jira User Stories & Acceptance Criteria)

### 🎫 التذكرة 1 (JIRA-VF-101): محرك تصنيف أعمار الديون التلقائي (Automated AR Aging Engine)
* **User Story:**
  > *"As a Corporate Credit & Collection Manager, I want the system to automatically categorize all unpaid enterprise invoices into dynamic aging buckets (Current, 1-30, 31-60, 61-90, 90+ Days), so that our collection team can instantly prioritize high-risk commercial accounts before they turn into bad debts."*
* **معايير القبول (Acceptance Criteria - Gherkin Syntax):**
  ```gherkin
  Scenario: Invoices crossing the 90-day threshold
    Given an enterprise invoice has an unpaid outstanding balance
    When the system's daily batch job calculates the days past due
    And the days past due exceeds 90 days
    Then the invoice must be automatically assigned to the "90+ Days Critical Bad Debt Risk" bucket
    And the client's credit limit must be automatically restricted from requesting additional capacity.
  ```

---

### 🎫 التذكرة 2 (JIRA-VF-102): المطابقة البنكية التلقائية اللحظية (Automated SWIFT Reconciliation)
* **User Story:**
  > *"As an Enterprise Billing Specialist, I want the system to parse incoming bank statement feeds and match SWIFT payment references with open invoice IDs, so that customer accounts are credited in real-time without manual spreadsheet data entry."*
* **معايير القبول (Acceptance Criteria):**
  ```gherkin
  Scenario: Exact Amount and Invoice ID Match
    Given a bank SWIFT transfer is received with a valid Invoice ID reference
    When the reconciliation engine matches the paid amount with the total due amount
    Then the invoice status must instantly change to "Paid"
    And the variance amount must be set to 0.00
    And an automated payment confirmation receipt must be dispatched to the client portal.
  ```

---

## 🛡️ 5. المتطلبات غير الوظيفية (Non-Functional Requirements - NFR)

| المعرف | فئة المتطلب | المواصفة المعيارية الدقيقة |
| :--- | :--- | :--- |
| **NFR-VF-01** | **الدقة المحاسبية (Data Integrity)** | دقة حسابية بنسبة **100%** مع صفر تقريب أو أخطاء كسور في حساب ضرائب القيمة المضافة وغرامات معامل القدرة. |
| **NFR-VF-02** | **سرعة المعالجة (Processing Speed)** | القدرة على معالجة وتوليد **10,000 فاتورة B2B متزامنة في أقل من دقيقة واحدة**. |
| **NFR-VF-03** | **سجل التدقيق الرقابي (Audit Trail & Logging)** | تسجيل كل عملية تعديل أو تسوية بنكية برقم المستخدم، التاريخ، الوقت، والتوقيع الرقمي (Immutable Audit Log). |

---

## 💰 6. دراسة الأثر المالي والعائد الاستثماري (Financial ROI)

* **إجمالي الفواتير الصادرة في الدورة:** 27.6 مليون جنيه.
* **المتحصلات الفورية:** 15.2 مليون جنيه.
* **الأثر المالي المباشر للنظام:**
  * تقليص تكاليف التشغيل الإداري والورقي بنسبة **75%**.
  * استرداد ديون متأخرة كانت مهددة بالإعدام بقيمة تفوق **5.5 مليون جنيه**.
  * **تسريع دورة تحصيل الكاش (DSO - Days Sales Outstanding):** من 75 يوماً إلى **28 يوماً فقط**!
