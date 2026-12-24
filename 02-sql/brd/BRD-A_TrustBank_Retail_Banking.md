**TrustBank Ltd.**

Business Requirements Document

Retail Banking Data Mart — SQL Analytics on MySQL

| **Item**       | **Detail**                                                          |
|----------------|---------------------------------------------------------------------|
| Document ID    | TB-BRD-2026-02                                                      |
| Version        | 1.0 (Approved)                                                      |
| Date           | 18 December 2026                                                    |
| Prepared by    | Vignesh Raman, Business Analyst – Data Office                       |
| Approved by    | Ramesh Subramanian, Chief Executive Officer                         |
| Classification | Internal — shared with the analytics consultant for this engagement |

*Fictional company and data, created for the PCGAI analytics training
programme.*

# Document Control

## Version history

| **Version** | **Date**    | **Author**                                    | **Change**                                        |
|-------------|-------------|-----------------------------------------------|---------------------------------------------------|
| 0.1         | 02 Dec 2026 | Vignesh Raman, Business Analyst – Data Office | First draft after stakeholder interviews          |
| 0.2         | 09 Dec 2026 | Vignesh Raman, Business Analyst – Data Office | Incorporated review comments from Anitha Krishnan |
| 1.0         | 18 Dec 2026 | Vignesh Raman, Business Analyst – Data Office | Approved for analysis                             |

## Approvals

| **Role**        | **Name**                                      | **Signature / Date**   |
|-----------------|-----------------------------------------------|------------------------|
| Project sponsor | Ramesh Subramanian, Chief Executive Officer   | Approved — 18 Dec 2026 |
| Business owner  | Anitha Krishnan, Head – Retail Banking        | Approved — 18 Dec 2026 |
| Prepared by     | Vignesh Raman, Business Analyst – Data Office | —                      |

## Distribution

Ramesh Subramanian, Chief Executive Officer; Anitha Krishnan, Head –
Retail Banking; Sanjay Menon, Chief Financial Officer; Fathima Khan,
Chief Risk Officer; branch managers; data office; analytics consultant.

## Contents

# 1. Executive Summary

TrustBank is a South Indian retail bank with 12 branches in seven
cities. Customer, account, transaction, loan and card data now sit in a
MySQL database that replaced dozens of branch spreadsheets. Leadership
wants standard answers from this database instead of manual Excel
reports.

This document defines the requirements for a SQL analytics layer on the
TrustBank database for January 2024 – December 2025: data-quality
checks, standard KPIs (deposits, CASA ratio, NPA, digital adoption),
branch and customer analysis, and reusable queries and views.

# 2. Business Background

Founded in 1998 in Chennai, TrustBank serves about 1,500 retail and
business customers per the current extract through branches in Chennai,
Coimbatore, Madurai, Bengaluru, Hyderabad, Kochi and Tiruchirappalli.
Products: Savings, Current and Fixed Deposit accounts; Home, Personal,
Vehicle, Education and Gold loans; debit and credit cards.

Until 2024, each branch sent monthly Excel reports. These files were
inconsistent, could not be joined and broke above a few hundred thousand
rows. The bank moved core data to MySQL in mid-2024; transactions before
July 2024 still carry the old core-banking channel codes.

| **Fact**             | **Value**                                                                                        |
|----------------------|--------------------------------------------------------------------------------------------------|
| Head office          | Chennai, Tamil Nadu                                                                              |
| Branches             | 12 in Chennai (3), Coimbatore (2), Bengaluru (2), Hyderabad (2), Madurai, Kochi, Tiruchirappalli |
| Customers in extract | 1,512 records                                                                                    |
| Accounts             | 2,238 (Savings, Current, FD)                                                                     |
| Transactions         | 47,402 (Jan 2024 – Dec 2025)                                                                     |
| Loans                | 560                                                                                              |
| Cards                | About 1,500 debit and credit cards                                                               |
| Database             | MySQL 8 — schema trustbank                                                                       |

# 3. Current State and Problem Statement

## How reporting works today

- Branch managers export data and email Excel reports to head office
  each month.

- Finance consolidates deposits and loans manually; figures differ from
  branch reports.

- Risk reviews NPAs from a separate list maintained by each branch.

- No single view of a customer across accounts, loans and cards.

## Pain points

- Monthly MIS takes five working days and still has reconciliation gaps.

- Excel files crash with the full transaction history.

- NPA tagging is inconsistent: some long-overdue loans are still marked
  Active.

- Duplicate customer records (same PAN) create KYC and reporting risk.

## Problem statement

*TrustBank leadership cannot get reliable, repeatable answers on
deposits, loan quality, customer activity and digital adoption because
data is reported manually from spreadsheets instead of queried from a
single trusted database.*

# 4. Business Objectives

| **ID** | **Objective**                         | **Success measure**                                              |
|--------|---------------------------------------|------------------------------------------------------------------|
| OBJ-01 | Build and load the trustbank database | All six tables created with keys; row counts match the extract   |
| OBJ-02 | Audit data quality with SQL           | Every issue found by a query, counted and logged                 |
| OBJ-03 | Standard KPIs from SQL                | Deposits, CASA ratio, NPA %, UPI share produced by saved queries |
| OBJ-04 | Branch and customer insight           | Branch ranking, dormant accounts, customer 360                   |
| OBJ-05 | Reusable reporting layer              | Views for monthly KPIs                                           |

# 5. Scope

## In scope

- The trustbank MySQL schema and data extract

- DDL, DML, SELECT queries, joins, aggregations, window functions, views

- Data-quality audit and KPI definitions

- Findings and recommendations

## Out of scope

- Changes to the production core-banking system

- Regulatory returns filing

- Credit scoring models

- Front-end dashboards (Power BI module)

# 6. Stakeholders

| **Stakeholder**      | **Role**                      | **Interest in this project**            | **RACI** |
|----------------------|-------------------------------|-----------------------------------------|----------|
| Ramesh Subramanian   | CEO (sponsor)                 | Growth, deposits, digital adoption      | A        |
| Anitha Krishnan      | Head – Retail Banking (owner) | Branch performance, customers, dormancy | R        |
| Sanjay Menon         | CFO                           | Deposits, CASA ratio, loan book         | C        |
| Fathima Khan         | Chief Risk Officer            | NPA, KYC, duplicate customers           | C        |
| Branch managers      | Branch heads                  | Their branch metrics                    | I        |
| Analytics consultant | Analyst (you)                 | Deliver queries and insights            | R        |

*R = Responsible, A = Accountable, C = Consulted, I = Informed.*

# 7. Key Business Questions

Leadership has asked for evidence-based answers to the following
questions. Q1–Q3 are the priority items raised in the last management
review.

| **ID** | **Question**                                                                                   | **Raised by**         |
|--------|------------------------------------------------------------------------------------------------|-----------------------|
| Q1     | What are total deposits by account type and what is our CASA ratio?                            | CFO                   |
| Q2     | Which branch has the highest NPA %, and which loans are overdue \> 90 days but not tagged NPA? | Chief Risk Officer    |
| Q3     | How many savings accounts are dormant by activity but still marked Active?                     | Head – Retail Banking |
| Q4     | How has UPI's share of debit transactions changed from 2024 to 2025?                           | CEO                   |
| Q5     | How many customers are duplicated (same PAN) and which IDs are affected?                       | Chief Risk Officer    |
| Q6     | Rank branches by deposits and show month-on-month change in transaction value.                 | CEO                   |
| Q7     | What are the top spending categories in each city?                                             | Head – Retail Banking |

# 8. Business Requirements

Priority follows MoSCoW: Must have, Should have, Could have. All Must
items are required for sign-off.

| **ID** | **Requirement**                                                             | **Priority** | **Acceptance criteria**                                                                                                       |
|--------|-----------------------------------------------------------------------------|--------------|-------------------------------------------------------------------------------------------------------------------------------|
| BR-01  | Create the trustbank database and six tables with primary and foreign keys. | Must         | Schema matches the data dictionary; script runs without errors.                                                               |
| BR-02  | Load the data extract.                                                      | Must         | Row counts per table match Section 10.                                                                                        |
| BR-03  | Audit data quality with SQL.                                                | Must         | Queries count invalid amounts, dates after the period, legacy channel codes, city variants, missing contacts, duplicate PANs. |
| BR-04  | Standardise values in queries.                                              | Must         | CASE/TRIM/UPPER logic maps channels and cities to standard values.                                                            |
| BR-05  | Produce deposit and CASA KPIs.                                              | Must         | By account type and branch; closed accounts excluded.                                                                         |
| BR-06  | Analyse transactions over time.                                             | Must         | Monthly volume and value; UPI share by year; invalid rows excluded.                                                           |
| BR-07  | Join tables for branch and customer views.                                  | Must         | Branch deposits with city; customers without loans; customer 360 for any ID.                                                  |
| BR-08  | Assess loan quality.                                                        | Must         | NPA % by branch; mis-tagged loans listed.                                                                                     |
| BR-09  | Identify dormant accounts.                                                  | Must         | No valid transaction since 1 Jul 2025; count still marked Active.                                                             |
| BR-10  | Use window functions for rankings and trends.                               | Must         | RANK of branches, LAG month-on-month, ROW_NUMBER top-N per city.                                                              |
| BR-11  | Create reporting views.                                                     | Should       | At least two views (e.g. vw_branch_kpis, vw_monthly_txns).                                                                    |
| BR-12  | Document queries and findings.                                              | Must         | Commented .sql files and a README with results and recommendations.                                                           |

# 9. Reporting and Dashboard Requirements

## Key performance indicators

| **KPI**             | **Definition / formula**                                     | **Owner** |
|---------------------|--------------------------------------------------------------|-----------|
| Total deposits      | Σ current_balance of accounts not Closed                     | CFO       |
| CASA ratio %        | (Savings + Current balances) ÷ total deposits                | CFO       |
| NPA %               | Outstanding of loans overdue \> 90 days ÷ total outstanding  | CRO       |
| UPI share %         | UPI debit transactions ÷ all debit transactions (valid only) | CEO       |
| Dormant accounts    | Savings, not Closed, no valid transaction since 1 Jul 2025   | Retail    |
| Avg savings balance | Mean current_balance of Savings accounts not Closed          | Retail    |

## Management dashboard

- Saved query pack producing every KPI above for any period.

- Views that Power BI (Module 4) can read directly.

- Each query commented with its business question ID.

# 10. Data Requirements

## Source data

Two SQL scripts: trustbank_01_schema.sql (tables) and
trustbank_02_data.sql (data). Run in MySQL Workbench with File → Run SQL
Script.

| **Sheet**    | **Content**            | **Grain**                   | **Approx. records** |
|--------------|------------------------|-----------------------------|---------------------|
| branches     | Branch master          | One row per branch          | 12                  |
| customers    | Customer master        | One row per customer record | 1,512               |
| accounts     | Accounts               | One row per account         | 2,238               |
| transactions | Account transactions   | One row per transaction     | 47,402              |
| loans        | Loan accounts          | One row per loan            | 560                 |
| cards        | Debit and credit cards | One row per card            | ≈1,500              |

## Data dictionary

**branches**

| **Column**                | **Type**        | **Description**     | **Example**          |
|---------------------------|-----------------|---------------------|----------------------|
| branch_id                 | VARCHAR(6) PK   | Branch code         | TB-B01               |
| branch_name, city, state  | VARCHAR         | Branch and location | TrustBank Anna Nagar |
| ifsc_code                 | CHAR(11) UNIQUE | IFSC                | TRBK0000001          |
| opened_on, branch_manager | DATE, VARCHAR   | Attributes          | —                    |

**customers**

| **Column**                                   | **Type**      | **Description**                  | **Example** |
|----------------------------------------------|---------------|----------------------------------|-------------|
| customer_id                                  | VARCHAR(8) PK | Customer ID                      | C00451      |
| first_name, last_name, gender, date_of_birth | Mixed         | Personal details                 | —           |
| city                                         | VARCHAR(40)   | Home city (spellings vary)       | Chennai     |
| phone, email                                 | VARCHAR       | Contact (may be NULL)            | —           |
| pan_number                                   | CHAR(10)      | Tax ID — one per real person     | ABCDE1234F  |
| customer_since                               | DATE          | Relationship start               | 2015-06-01  |
| segment                                      | VARCHAR(10)   | Retail, Premium, Senior, Student | Retail      |
| kyc_status                                   | VARCHAR(12)   | Verified, Pending, Expired       | Verified    |

**accounts**

| **Column**      | **Type**       | **Description**            | **Example**  |
|-----------------|----------------|----------------------------|--------------|
| account_id      | VARCHAR(12) PK | Account number             | TB0000000123 |
| customer_id     | FK → customers | Owner                      | C00451       |
| branch_id       | FK → branches  | Home branch                | TB-B03       |
| account_type    | VARCHAR(10)    | Savings, Current, FD       | Savings      |
| opened_on       | DATE           | Opening date               | 2019-02-11   |
| status          | VARCHAR(10)    | Active, Dormant, Closed    | Active       |
| current_balance | DECIMAL(14,2)  | Balance on 31 Dec 2025 (₹) | 84520.50     |

**transactions**

| **Column**   | **Type**      | **Description**                                                         | **Example**         |
|--------------|---------------|-------------------------------------------------------------------------|---------------------|
| txn_id       | BIGINT PK     | Transaction ID                                                          | 1004521             |
| account_id   | FK → accounts | Account                                                                 | TB0000000123        |
| txn_datetime | DATETIME      | Date and time                                                           | 2025-03-14 18:22:05 |
| txn_type     | VARCHAR(6)    | Credit or Debit                                                         | Debit               |
| channel      | VARCHAR(10)   | UPI, Card, ATM, NEFT, IMPS, RTGS, Branch (legacy codes before Jul 2024) | UPI                 |
| category     | VARCHAR(20)   | Salary, Groceries, Rent, …                                              | Groceries           |
| amount       | DECIMAL(12,2) | Amount (₹), should be \> 0                                              | 1450.00             |

**loans**

| **Column**                                   | **Type**       | **Description**                          | **Example** |
|----------------------------------------------|----------------|------------------------------------------|-------------|
| loan_id                                      | VARCHAR(10) PK | Loan account                             | LN000123    |
| customer_id, branch_id                       | FK             | Borrower and branch                      | —           |
| loan_type                                    | VARCHAR(12)    | Home, Personal, Vehicle, Education, Gold | Personal    |
| principal, interest_rate, tenure_months, emi | Numbers        | Loan terms                               | —           |
| disbursed_on                                 | DATE           | Disbursal date                           | 2023-08-10  |
| outstanding                                  | DECIMAL(14,2)  | Principal outstanding on 31 Dec 2025     | 245000.00   |
| overdue_days                                 | INT            | Days past due                            | 0           |
| status                                       | VARCHAR(10)    | Active, Closed, NPA                      | Active      |

**cards**

| **Column**                      | **Type**                             | **Description**                     | **Example**   |
|---------------------------------|--------------------------------------|-------------------------------------|---------------|
| card_id                         | VARCHAR(10) PK                       | Card ID                             | CD0000123     |
| customer_id                     | FK → customers                       | Holder                              | C00451        |
| account_id                      | FK → accounts, NULL for credit cards | Linked account                      | TB0000000123  |
| card_type, network              | VARCHAR                              | Debit/Credit; RuPay/Visa/Mastercard | Debit / RuPay |
| issued_on, credit_limit, status | Mixed                                | Attributes                          | —             |

# 11. Business Rules

| **ID** | **Rule**                                                                                                                                                                      |
|--------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| BRL-01 | Only transactions with amount \> 0 and dated on or before 31 Dec 2025 are valid for analysis.                                                                                 |
| BRL-02 | Legacy channel codes map to current channels: UPI-P2M/UPI-P2P → UPI, POS/CARD-POS → Card, ATM-WDL → ATM, IMPS-P2A → IMPS, NEFT-OUT → NEFT, RTGS-OUT → RTGS, BR-CASH → Branch. |
| BRL-03 | Cities are reported by current names (Chennai, Bengaluru, Kochi, Tiruchirappalli, Coimbatore, Hyderabad, Madurai).                                                            |
| BRL-04 | Closed accounts are excluded from deposit KPIs.                                                                                                                               |
| BRL-05 | A loan overdue more than 90 days is an NPA regardless of its status value.                                                                                                    |
| BRL-06 | Two customer records with the same PAN are the same person; report them, do not delete them.                                                                                  |
| BRL-07 | A Savings account with no valid transaction since 1 Jul 2025 is dormant by activity.                                                                                          |

# 12. Known Data Quality Observations

The following issues were reported by users during requirement
interviews. The list is not exhaustive: the analyst is expected to
profile all data independently, log every issue found and agree the
treatment of each with the business owner before analysis.

| **Reported by**   | **Observation**                                                                                        |
|-------------------|--------------------------------------------------------------------------------------------------------|
| Data office       | Some transactions have zero or negative amounts.                                                       |
| Data office       | A few transactions carry dates after the extract period (system clock issue).                          |
| IT                | Transactions before July 2024 use old core-banking channel codes.                                      |
| Branch operations | City names are typed in different ways, including old names.                                           |
| Compliance        | Some customers exist twice with the same PAN.                                                          |
| Risk              | Some loans overdue for months are still marked Active.                                                 |
| Retail banking    | Some savings accounts have no activity for months but are still Active; a few show a negative balance. |
| Branch operations | Email and phone are missing for some customers.                                                        |

# 13. Assumptions, Constraints and Dependencies

## Assumptions

- Balances and outstanding amounts are as of 31 Dec 2025.

- The extract contains all transactions for the period.

## Constraints

- MySQL 8 (or compatible); queries must run on the provided schema.

- Customer personal data stays inside the database; no exports with
  names and PAN.

## Dependencies

- Risk to confirm the NPA rule (BRL-05).

- IT to confirm the legacy channel mapping (BRL-02).

# 14. Non-Functional Requirements

| **ID** | **Area**        | **Requirement**                                                |
|--------|-----------------|----------------------------------------------------------------|
| NFR-01 | Readability     | Queries formatted, aliased and commented with the question ID. |
| NFR-02 | Correctness     | Results reconcile with the KPI totals agreed with Finance.     |
| NFR-03 | Reusability     | KPI logic in views where it will be reused.                    |
| NFR-04 | Version control | All .sql files committed to Git daily.                         |

# 15. Deliverables and Timeline

| **Milestone** | **Deliverable**                                    | **Due** |
|---------------|----------------------------------------------------|---------|
| M1            | Database created and loaded (BR-01, BR-02)         | Day 8   |
| M2            | Data-quality audit and core queries (BR-03, BR-04) | Day 8   |
| M3            | KPIs and aggregations (BR-05, BR-06)               | Day 9   |
| M4            | Joins (BR-07 – BR-09)                              | Day 10  |
| M5            | Window functions (BR-10)                           | Day 11  |
| M6            | Views and documentation (BR-11, BR-12)             | Day 12  |

# 16. Acceptance and Sign-off

- All Must requirements demonstrated by running the queries live.

- KPI values reconcile with the trainer's reference results.

- Repository contains commented scripts and README.

| **Name**           | **Role**                | **Decision** | **Date** |
|--------------------|-------------------------|--------------|----------|
| Ramesh Subramanian | Chief Executive Officer |              |          |
| Anitha Krishnan    | Head – Retail Banking   |              |          |

# Appendix A — Glossary

| **Term** | **Meaning**                                                              |
|----------|--------------------------------------------------------------------------|
| CASA     | Current Account + Savings Account deposits — low-cost funds for the bank |
| NPA      | Non-performing asset: loan overdue more than 90 days                     |
| PAN      | Permanent Account Number (tax ID)                                        |
| IFSC     | Bank branch code                                                         |
| Dormant  | Account with no customer activity for a long period                      |
| MoM      | Month on month                                                           |

# Appendix B — Programme Mapping (for trainees)

This appendix is not part of the client document. It maps the
requirements to the training schedule.

| **Day** | **Work on**                       | **Submit to (your repo)** |
|---------|-----------------------------------|---------------------------|
| 7       | Database concepts; BR-01 together | guided practice           |
| 8       | BR-02 – BR-04                     | guided practice           |
| 9       | BR-05, BR-06                      | guided practice           |
| 10      | BR-07 – BR-09                     | guided practice           |
| 11      | BR-10                             | guided practice           |
| 12      | BR-11, BR-12                      | guided practice           |

**Career-track extension:** deliver the Could-have requirement that
matches your track — not applicable — TrustBank is the shared in-class
case; track extensions are in your PayWave BRD.
