**PayWave Digital Payments Pvt. Ltd. — Coimbatore Region**

Business Requirements Document

Wallet Payments Analytics — SQL on MySQL

| **Item**       | **Detail**                                                          |
|----------------|---------------------------------------------------------------------|
| Document ID    | PW2-BRD-2026-01                                                     |
| Version        | 1.0 (Approved)                                                      |
| Date           | 18 December 2026                                                    |
| Prepared by    | Harini Ramesh, Business Analyst                                     |
| Approved by    | Senthil Murugan, Regional Business Head                             |
| Classification | Internal — shared with the analytics consultant for this engagement |

*Fictional company and data, created for the PCGAI analytics training
programme.*

# Document Control

## Version history

| **Version** | **Date**    | **Author**                      | **Change**                                        |
|-------------|-------------|---------------------------------|---------------------------------------------------|
| 0.1         | 02 Dec 2026 | Harini Ramesh, Business Analyst | First draft after stakeholder interviews          |
| 0.2         | 09 Dec 2026 | Harini Ramesh, Business Analyst | Incorporated review comments from Priya Natarajan |
| 1.0         | 18 Dec 2026 | Harini Ramesh, Business Analyst | Approved for analysis                             |

## Approvals

| **Role**        | **Name**                                    | **Signature / Date**   |
|-----------------|---------------------------------------------|------------------------|
| Project sponsor | Senthil Murugan, Regional Business Head     | Approved — 18 Dec 2026 |
| Business owner  | Priya Natarajan, Head – Payments Operations | Approved — 18 Dec 2026 |
| Prepared by     | Harini Ramesh, Business Analyst             | —                      |

## Distribution

Senthil Murugan, Regional Business Head; Priya Natarajan, Head –
Payments Operations; Gowtham Raj, Risk & Compliance Manager; Keerthana
S, Head – Growth; analytics consultant.

## Contents

# 1. Executive Summary

PayWave is a digital wallet that lets users pay merchants by QR code,
send money to friends, pay bills and recharge mobiles. The Coimbatore
region launched in 2024 and in 2025 handled payments for about 113
merchants and well over a thousand users.

Regional leadership needs a SQL analytics layer on the 2025 payments
database to measure growth, reliability, merchant risk and campaign
return, and to audit data quality after several incidents reported by
customers and partners.

# 2. Business Background

PayWave Coimbatore works with five partner banks (Kaveri, Deccan,
Coastal, Sahyadri and Vindhya) that process the money movement behind
each payment. Revenue comes from the merchant discount rate (MDR)
charged on merchant payments; cashback campaigns are used to acquire and
retain users.

In 2025 the region ran five campaigns, including the FIRST100 Welcome
Bonus for new users in September 2025. The operations team also handled
a week of customer complaints about failed payments and a spike in
refund requests at one merchant.

| **Fact**          | **Value**                                                                                     |
|-------------------|-----------------------------------------------------------------------------------------------|
| Region            | Coimbatore, Tamil Nadu                                                                        |
| Merchants         | 113 across Food & Dining, Grocery, Fuel, Travel, Shopping, Pharmacy, Education, Entertainment |
| Users             | About 1,300–1,900 (exact count in your extract)                                               |
| Transactions 2025 | About 14,000–20,000 (exact count in your extract)                                             |
| Partner banks     | Kaveri, Deccan, Coastal, Sahyadri, Vindhya                                                    |
| Campaigns 2025    | 5 (CMP01–CMP05)                                                                               |
| Database          | MySQL 8 — schema paywave                                                                      |

# 3. Current State and Problem Statement

## How reporting works today

- Operations pulls daily CSV exports from the payments platform into
  Excel.

- Refunds are handled by the support team in a separate tool and
  reconciled monthly.

- Campaign results are reported by the growth team from sign-up counts
  only.

- Partner bank failures are noticed only when customers complain.

## Pain points

- No weekly view of failure rates by partner bank.

- Merchant refund abuse is detected late.

- Campaigns are judged on sign-ups, not on whether users stay.

- Duplicate postings and inconsistent master data distort GMV and
  cashback figures.

## Problem statement

*PayWave Coimbatore cannot reliably measure growth, payment reliability,
merchant risk and campaign return because analysis is done on
spreadsheet exports instead of SQL queries on a trusted payments
database.*

# 4. Business Objectives

| **ID** | **Objective**                        | **Success measure**                                                                   |
|--------|--------------------------------------|---------------------------------------------------------------------------------------|
| OBJ-01 | Create and load the paywave database | Tables built from the data dictionary with keys and checks; data loads without errors |
| OBJ-02 | Audit data quality                   | Every issue in Section 12 quantified by a query                                       |
| OBJ-03 | Standard payment KPIs                | GMV, success rate, MAU, average ticket, MDR revenue from saved queries                |
| OBJ-04 | Answer Q1–Q7                         | Each answered with a query, result and recommendation                                 |
| OBJ-05 | Reusable reporting views             | Views for monthly KPIs and merchant performance                                       |

# 5. Scope

## In scope

- The 2025 paywave extract for the region

- Database design (DDL), data load, data-quality audit

- Queries, joins, aggregations, window functions, views

- Findings and recommendations

## Out of scope

- Changes to the payments platform

- Settlement with partner banks

- Fraud prediction models

- Dashboards (Power BI module)

# 6. Stakeholders

| **Stakeholder**      | **Role**                           | **Interest in this project**                  | **RACI** |
|----------------------|------------------------------------|-----------------------------------------------|----------|
| Senthil Murugan      | Regional Business Head (sponsor)   | Growth, revenue, campaign ROI                 | A        |
| Priya Natarajan      | Head – Payments Operations (owner) | Success rates, bank reliability, data quality | R        |
| Gowtham Raj          | Risk & Compliance Manager          | Refund abuse, suspicious merchants            | C        |
| Keerthana S          | Head – Growth                      | Campaigns, acquisition, retention             | C        |
| Analytics consultant | Analyst (you)                      | Deliver the SQL solution                      | R        |

*R = Responsible, A = Accountable, C = Consulted, I = Informed.*

# 7. Key Business Questions

Leadership has asked for evidence-based answers to the following
questions. Q1–Q3 are the priority items raised in the last management
review.

| **ID** | **Question**                                                                                                                                                                     | **Raised by**   |
|--------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------|
| Q1     | One merchant has generated an unusual number of refunds in recent months. Which merchant, since when, its refund rate versus other merchants, and the value refunded?            | Gowtham Raj     |
| Q2     | Customers complained about failed payments for about a week. Which partner bank, which week, and how far above normal was the failure rate?                                      | Priya Natarajan |
| Q3     | The FIRST100 Welcome Bonus brought many sign-ups. Are those users still active 31–60 days after joining compared with other users? What did each retained user cost in cashback? | Keerthana S     |
| Q4     | Which categories and merchants drive GMV and MDR revenue?                                                                                                                        | Senthil Murugan |
| Q5     | How did monthly active users and GMV trend through 2025, month on month?                                                                                                         | Senthil Murugan |
| Q6     | What did each campaign cost in cashback compared with the GMV it supported?                                                                                                      | Keerthana S     |
| Q7     | How reliable is our data? List every issue with counts.                                                                                                                          | Priya Natarajan |

# 8. Business Requirements

Priority follows MoSCoW: Must have, Should have, Could have. All Must
items are required for sign-off.

| **ID** | **Requirement**                                                | **Priority** | **Acceptance criteria**                                                                                                                                               |
|--------|----------------------------------------------------------------|--------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| BR-01  | Design and create the paywave tables from the data dictionary. | Must         | PK, FK, NOT NULL, DEFAULT and CHECK constraints; script runs cleanly.                                                                                                 |
| BR-02  | Load the data extract.                                         | Must         | Row counts per table reported; zero load errors.                                                                                                                      |
| BR-03  | Audit data quality with SQL.                                   | Must         | Counts for duplicates, cashback on failed payments, refunds \> amount, refunds on failed payments, sign-up after first payment, NULL/variant city, category variants. |
| BR-04  | Standardise categories and cities in queries or views.         | Should       | CASE logic maps all variants; duplicates excluded from KPIs.                                                                                                          |
| BR-05  | Produce core KPIs.                                             | Must         | GMV, success rate, MAU, average ticket by month, type and category.                                                                                                   |
| BR-06  | Analyse merchants with joins.                                  | Must         | GMV, refunds, refund rate and MDR revenue per merchant.                                                                                                               |
| BR-07  | Measure partner bank reliability.                              | Must         | Weekly failure rate by bank.                                                                                                                                          |
| BR-08  | Evaluate campaigns.                                            | Must         | Cashback cost, users acquired, 60-day retention by sign-up source.                                                                                                    |
| BR-09  | Use window functions.                                          | Must         | Top merchants per category (DENSE_RANK), MoM growth (LAG), running GMV (SUM OVER).                                                                                    |
| BR-10  | Answer Q1–Q7.                                                  | Must         | Query, result table and one-line recommendation for each.                                                                                                             |
| BR-11  | Create reporting views.                                        | Should       | vw_monthly_kpis and vw_merchant_performance at minimum.                                                                                                               |
| BR-12  | Document the work.                                             | Must         | Commented .sql files and README with results, issues and recommendations.                                                                                             |
| BR-13  | Management summary of findings.                                | Could        | One-page summary with two charts built from query outputs.                                                                                                            |
| BR-14  | User-level feature table for future modelling.                 | Could        | One row per user: recency, frequency, GMV, failure rate, refund ratio, campaign flag.                                                                                 |
| BR-15  | Database engineering extras.                                   | Could        | Indexes justified with EXPLAIN before/after; a stored procedure for monthly merchant settlement; a trigger logging refunds.                                           |
| BR-16  | Application access to the database.                            | Could        | Python script (mysql-connector) that runs the KPI queries and writes a CSV report.                                                                                    |

# 9. Reporting and Dashboard Requirements

## Key performance indicators

| **KPI**              | **Definition / formula**                                                            | **Owner**     |
|----------------------|-------------------------------------------------------------------------------------|---------------|
| GMV                  | Σ amount of Success transactions                                                    | Business Head |
| Success rate %       | Success ÷ all transactions                                                          | Payments Ops  |
| Monthly active users | Distinct users with a Success transaction in the month                              | Growth        |
| Average ticket       | GMV ÷ Success transactions                                                          | Business Head |
| Refund rate %        | Refunds ÷ Success merchant payments                                                 | Risk          |
| MDR revenue          | Σ amount × merchant mdr_pct ÷ 100, Success merchant payments                        | Business Head |
| Cashback cost        | Σ cashback of Success transactions                                                  | Growth        |
| 60-day retention %   | Users with a Success payment 31–60 days after sign-up ÷ users signed up (to 31 Oct) | Growth        |

## Management dashboard

- Saved query pack producing every KPI above.

- Views usable by Power BI in Module 4.

- Each query commented with its requirement or question ID.

# 10. Data Requirements

## Source data

One SQL data file per analyst (PayWave\_\<ID\>\_data.sql) containing
INSERT statements with column names. Create the tables first (BR-01),
then run the file in MySQL Workbench with File → Run SQL Script.

| **Sheet**    | **Content**          | **Grain**            | **Approx. records** |
|--------------|----------------------|----------------------|---------------------|
| merchants    | Merchant master      | One row per merchant | 113                 |
| campaigns    | Campaign calendar    | One row per campaign | 5                   |
| users        | Registered users     | One row per user     | 1,300–1,900         |
| transactions | All payment attempts | One row per attempt  | 14,000–20,000       |
| refunds      | Refunds processed    | One row per refund   | 230–380             |

## Data dictionary

**merchants**

| **Column**    | **Type**      | **Description**                    | **Example**    |
|---------------|---------------|------------------------------------|----------------|
| merchant_id   | VARCHAR(6) PK | Merchant code                      | M0011          |
| merchant_name | VARCHAR(80)   | Trading name                       | Sri Fresh Mart |
| category      | VARCHAR(30)   | Merchant category (spellings vary) | Grocery        |
| city          | VARCHAR(40)   | City                               | Coimbatore     |
| onboarded_on  | DATE          | Go-live date                       | 2024-11-02     |
| mdr_pct       | DECIMAL(4,2)  | Merchant discount rate %           | 1.50           |

**campaigns**

| **Column**                 | **Type**      | **Description**               | **Example**            |
|----------------------------|---------------|-------------------------------|------------------------|
| campaign_id                | VARCHAR(6) PK | Campaign code                 | CMP03                  |
| campaign_name              | VARCHAR(60)   | Name                          | FIRST100 Welcome Bonus |
| start_date, end_date       | DATE          | Campaign window (end ≥ start) | —                      |
| cashback_pct, max_cashback | DECIMAL       | Cashback % and cap (₹)        | 100.00 / 100.00        |
| audience                   | VARCHAR(20)   | All users or New users        | New users              |

**users**

| **Column**                       | **Type**                  | **Description**                           | **Example** |
|----------------------------------|---------------------------|-------------------------------------------|-------------|
| user_id                          | VARCHAR(8) PK             | User ID                                   | U000123     |
| full_name, gender, date_of_birth | Mixed                     | Profile                                   | —           |
| city                             | VARCHAR(40)               | City (may be NULL or spelled differently) | Coimbatore  |
| signup_date                      | DATE                      | Registration date                         | 2025-05-04  |
| kyc_level                        | VARCHAR(10)               | Minimum or Full                           | Full        |
| device_os                        | VARCHAR(10)               | Android or iOS                            | Android     |
| referred_by                      | VARCHAR(8) FK → users     | Referrer, NULL if none                    | U000045     |
| signup_campaign                  | VARCHAR(6) FK → campaigns | Campaign at sign-up, NULL if organic      | CMP03       |

**transactions**

| **Column**   | **Type**                        | **Description**                         | **Example**         |
|--------------|---------------------------------|-----------------------------------------|---------------------|
| txn_id       | BIGINT PK                       | Payment attempt ID                      | 900001234           |
| user_id      | FK → users                      | Payer                                   | U000123             |
| merchant_id  | FK → merchants, NULL unless P2M | Payee merchant                          | M0011               |
| txn_type     | VARCHAR(10)                     | P2M, P2P, Bill Pay, Recharge, Add Money | P2M                 |
| amount       | DECIMAL(12,2) \> 0              | Amount (₹)                              | 450.00              |
| txn_time     | DATETIME                        | Time of attempt                         | 2025-08-14 19:05:22 |
| status       | VARCHAR(10)                     | Success, Failed, Pending                | Success             |
| bank_partner | VARCHAR(20)                     | Processing bank                         | Deccan Bank         |
| cashback     | DECIMAL(8,2) default 0          | Cashback credited (₹)                   | 25.00               |
| campaign_id  | FK → campaigns, NULL            | Campaign that paid the cashback         | CMP04               |

**refunds**

| **Column**    | **Type**          | **Description**     | **Example**       |
|---------------|-------------------|---------------------|-------------------|
| refund_id     | VARCHAR(10) PK    | Refund ID           | RF000045          |
| txn_id        | FK → transactions | Original payment    | 900001234         |
| refund_amount | DECIMAL(12,2)     | Amount refunded (₹) | 450.00            |
| refund_date   | DATE              | Refund date         | 2025-08-15        |
| reason        | VARCHAR(40)       | Reason code         | Item not received |

# 11. Business Rules

| **ID** | **Rule**                                                                                                                                          |
|--------|---------------------------------------------------------------------------------------------------------------------------------------------------|
| BRL-01 | Only Success transactions count towards GMV, MAU, cashback and MDR revenue.                                                                       |
| BRL-02 | Two postings by the same user to the same merchant for the same amount within 60 seconds are one payment (duplicate posting).                     |
| BRL-03 | Cashback must be 0 on Failed and Pending transactions.                                                                                            |
| BRL-04 | A refund cannot exceed the original amount and can only be issued against a Success payment.                                                      |
| BRL-05 | Sign-up date must be on or before the user's first transaction.                                                                                   |
| BRL-06 | Category variants map to the eight standard categories (e.g. Food → Food & Dining, Groceries → Grocery, Edu → Education, Movies → Entertainment). |
| BRL-07 | City variants map to Coimbatore; NULL city is reported as 'Unknown'.                                                                              |
| BRL-08 | Weekly figures use ISO weeks (Monday to Sunday).                                                                                                  |

# 12. Known Data Quality Observations

The following issues were reported by users during requirement
interviews. The list is not exhaustive: the analyst is expected to
profile all data independently, log every issue found and agree the
treatment of each with the business owner before analysis.

| **Reported by**     | **Observation**                                                                         |
|---------------------|-----------------------------------------------------------------------------------------|
| Payments Ops        | The platform sometimes posts the same payment twice within a few seconds.               |
| Finance             | Cashback appears on some failed payments.                                               |
| Support             | Some refunds are larger than the payment or were issued on failed payments.             |
| Growth              | A few users show a sign-up date after their first payment (migration from the old app). |
| Merchant onboarding | Merchant categories were typed by hand; spellings vary.                                 |
| Support             | User city is missing or spelled differently for some users.                             |

# 13. Assumptions, Constraints and Dependencies

## Assumptions

- The extract covers all payment attempts in 2025 for the region.

- MDR % in the merchant master applied all year.

## Constraints

- MySQL 8 (or compatible).

- User personal data must not leave the database.

## Dependencies

- Priya Natarajan to confirm the duplicate-posting rule (BRL-02).

- Keerthana S to confirm the retention definition.

# 14. Non-Functional Requirements

| **ID** | **Area**        | **Requirement**                                                           |
|--------|-----------------|---------------------------------------------------------------------------|
| NFR-01 | Readability     | Formatted, aliased queries with comments naming the BR/Q ID.              |
| NFR-02 | Integrity       | Constraints enforce keys and valid values in the schema.                  |
| NFR-03 | Performance     | Queries on transactions return in seconds; indexes justified where added. |
| NFR-04 | Version control | All .sql files committed daily.                                           |

# 15. Deliverables and Timeline

| **Milestone** | **Deliverable**                                                          | **Due**         |
|---------------|--------------------------------------------------------------------------|-----------------|
| M1            | Business understanding: story and table diagram                          | Day 7 (weekend) |
| M2            | Tables created and data loaded (BR-01, BR-02)                            | Day 8 home      |
| M3            | Data-quality audit and KPIs (BR-03 – BR-05)                              | Day 9 home      |
| M4            | Joins: merchants, banks, campaigns (BR-06 – BR-08)                       | Day 10 home     |
| M5            | Window functions (BR-09)                                                 | Day 11 home     |
| M6            | Final pack: Q1–Q7, views, documentation (BR-10 – BR-12 + one Could item) | Day 14          |

# 16. Acceptance and Sign-off

- All Must requirements demonstrated by running the queries.

- Results match the reference figures for your extract.

- Repository has commented scripts and a README.

| **Name**        | **Role**                   | **Decision** | **Date** |
|-----------------|----------------------------|--------------|----------|
| Senthil Murugan | Regional Business Head     |              |          |
| Priya Natarajan | Head – Payments Operations |              |          |

# Appendix A — Glossary

| **Term**  | **Meaning**                                                   |
|-----------|---------------------------------------------------------------|
| GMV       | Gross merchandise value — total value of successful payments  |
| MDR       | Merchant discount rate — fee charged to merchants per payment |
| P2M / P2P | Person-to-merchant / person-to-person payment                 |
| MAU       | Monthly active users                                          |
| Retention | Share of users still active after a period                    |
| ISO week  | Monday–Sunday week numbering                                  |

# Appendix B — Programme Mapping (for trainees)

This appendix is not part of the client document. It maps the
requirements to the training schedule.

| **Day** | **Work on**                                            | **Submit to (your repo)** |
|---------|--------------------------------------------------------|---------------------------|
| 7       | Weekend: concepts, PayWave story, table diagram        | 02-sql/day-07/            |
| 8       | BR-01, BR-02 — create tables, load data, first queries | 02-sql/day-08/            |
| 9       | BR-03 – BR-05 — data-quality audit and KPIs            | 02-sql/day-09/            |
| 10      | BR-06 – BR-08 — joins                                  | 02-sql/day-10/            |
| 11      | BR-09 — window functions                               | 02-sql/day-11/            |
| 12–14   | BR-10 – BR-12 + track item                             | 02-sql/project/           |

**Career-track extension:** deliver the Could-have requirement that
matches your track — Data Analyst → BR-13 · AI/ML Engineer → BR-14 · SQL
/ Database Developer → BR-15 · Software / Backend Developer → BR-16.
