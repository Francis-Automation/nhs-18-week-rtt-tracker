# NHS 18-Week RTT Waiting List Tracker & Breach Analysis

## 1. NHS Business Problem
Under the NHS Constitution, at least **92% of patients** on non-emergency consultant-led pathways should start treatment within **18 weeks** of referral (Referral-to-Treatment / RTT). Hospital Information and BI teams track active waiting lists daily to prevent long-wait breaches, prioritize urgent referrals, and allocate clinic capacity across hospital sites.

This project simulates an end-to-end NHS BI workflow: ingesting a raw, messy hospital waiting list extract across four East London sites (**Royal London, Newham, Whipps Cross, and Mile End**), cleaning data quality anomalies, flagging 18-week breaches, and building an executive summary dashboard.

## 2. Tools & Technical Stack
* **Python (`pandas`) — `rtt_cleaning_analysis.py`:** Automated deduplication (`.drop_duplicates()`), text standardization (`.str.title()`), missing-value handling (`.fillna(0).astype(int)`), 18-week breach flagging (`.loc`), and specialty-level aggregation (`.groupby()`).
* **SQL — `rtt_queries.sql`:** Business intelligence queries using `COUNT(DISTINCT patient_id)`, `CASE WHEN`, `GROUP BY`, and multi-condition filtering to isolate urgent breaches.
* **Microsoft Excel — `dashboard_preview.png`:** Interactive Pivot Table, Clustered Bar Chart, and Hospital Site Slicer built from `cleaned_rtt_data.csv`.

## 3. Key Analytical Findings (40 Unique Patient Pathways)
* **Data Quality Fixes:** Removed **2 duplicate records** (`patient_id` 1010 and 1030), standardized inconsistent casing (`cardiology`, `ORTHOPAEDICS`, `ent`), and imputed **2 missing `weeks_waited` entries** (`patient_id` 1004 and 1017).
* **Overall 18-Week Breach Rate:** Out of **40 unique patient records**, **17 patients (42.5%)** exceeded the 18-week RTT threshold while **23 patients (57.5%)** remained within target.
* **Highest-Risk Specialties:** **Cardiology** (5 breaches out of 8) and **Orthopaedics** (5 breaches out of 8) accounted for the highest volume of 18-week breaches, followed by **Ophthalmology** (3 breaches) and **Dermatology** (2 breaches).

## 4. Dashboard Preview
![NHS 18-Week RTT Dashboard](dashboard_preview.png)

## 5. Repository Structure
* `rtt_waiting_list.csv` — Raw synthetic hospital waiting list extract
* `rtt_cleaning_analysis.py` — Python `pandas` data cleaning & aggregation script
* `cleaned_rtt_data.csv` — Cleaned dataset ready for BI reporting
* `rtt_queries.sql` — SQL queries for NHS RTT reporting & urgent escalation
* `dashboard_preview.png` — Excel Pivot Table & Slicer dashboard screenshot

---
*Disclaimer: All patient IDs, clinical specialties, and waiting-time figures in this repository are 100% synthetic dummy data created for portfolio demonstration in compliance with UK GDPR and NHS Information Governance standards.*
