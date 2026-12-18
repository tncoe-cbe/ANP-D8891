**GreenLeaf Home Care Distributors Pvt. Ltd.**

Business Requirements Document

Sales, Returns & Incentive Analytics — Excel Reporting Solution

| **Item**       | **Detail**                                                          |
|----------------|---------------------------------------------------------------------|
| Document ID    | GL3-BRD-2026-01                                                     |
| Version        | 1.0 (Approved)                                                      |
| Date           | 18 December 2026                                                    |
| Prepared by    | Arun Nair, Business Analyst                                         |
| Approved by    | Thomas Mathew, Managing Director                                    |
| Classification | Internal — shared with the analytics consultant for this engagement |

*Fictional company and data, created for the PCGAI analytics training
programme.*

# Document Control

## Version history

| **Version** | **Date**    | **Author**                  | **Change**                                    |
|-------------|-------------|-----------------------------|-----------------------------------------------|
| 0.1         | 02 Dec 2026 | Arun Nair, Business Analyst | First draft after stakeholder interviews      |
| 0.2         | 09 Dec 2026 | Arun Nair, Business Analyst | Incorporated review comments from Meera Menon |
| 1.0         | 18 Dec 2026 | Arun Nair, Business Analyst | Approved for analysis                         |

## Approvals

| **Role**        | **Name**                         | **Signature / Date**   |
|-----------------|----------------------------------|------------------------|
| Project sponsor | Thomas Mathew, Managing Director | Approved — 18 Dec 2026 |
| Business owner  | Meera Menon, Head – Sales        | Approved — 18 Dec 2026 |
| Prepared by     | Arun Nair, Business Analyst      | —                      |

## Distribution

Thomas Mathew, Managing Director; Meera Menon, Head – Sales; Joseph
Pillai, Finance Manager; Suresh Chandran, Warehouse & Logistics Manager;
analytics consultant.

## Contents

# 1. Executive Summary

GreenLeaf Home Care Distributors Pvt. Ltd. distributes home care
products to 197 retailers across 8 towns in Kerala. Sales, returns and
targets are tracked in separate spreadsheets maintained by different
teams, and management has no single trusted view of performance.

This document sets out the requirements for an Excel-based analytics
solution covering January 2024 to December 2025: a cleaned and connected
dataset, standard KPIs, a salesperson incentive calculation, a one-page
management dashboard and answers to three questions raised at the last
management review.

# 2. Business Background

Founded in 2012 and headquartered in Kochi, GreenLeaf buys products in
cases from four brands — BrightNest, HomeShine, SafeHome, SparkClean —
and supplies hotel/canteen, kirana store, medical store, supermarket,
wholesaler outlets. A field team of 11 salespersons books orders on a
mobile app; goods are delivered from the Kochi warehouse, usually within
one to four days.

Home care demand in Kerala is shaped by Onam deep-cleaning and gifting,
Christmas, and the monsoon (mosquito repellents, floor cleaners). Liquid
products are prone to transit damage.

| **Fact**               | **Value**                                                                                    |
|------------------------|----------------------------------------------------------------------------------------------|
| Head office            | Kochi, Kerala                                                                                |
| Towns served           | Alappuzha, Kannur, Kochi, Kollam, Kozhikode, Palakkad, Thiruvananthapuram, Thrissur          |
| Product categories     | Air Freshener, Detergent Powder, Dishwash, Floor Cleaner, Mosquito Repellent, Toilet Cleaner |
| Brands                 | BrightNest, HomeShine, SafeHome, SparkClean                                                  |
| Active products (SKUs) | 14                                                                                           |
| Retailers              | 197 (Hotel/Canteen, Kirana Store, Medical Store, Supermarket, Wholesaler)                    |
| Field sales team       | 11 salespersons, each with a monthly sales target                                            |
| Peak seasons           | Onam (August–September), the monsoon (June–September) and Christmas (December)               |

# 3. Current State and Problem Statement

## How reporting works today

- Orders are exported monthly from the field sales app to Excel by the
  sales coordinator.

- The warehouse keeps a separate returns register; returns are not
  linked to order value.

- Monthly targets are set by the Head – Sales in a separate sheet;
  incentives are calculated manually by Finance.

- Retailer feedback is collected through a short survey twice a year and
  is not analysed.

## Pain points

- Totals differ between Sales and Finance because of duplicate and
  inconsistent records.

- Incentive calculation takes Finance two to three days each month and
  is often disputed.

- Returns are rising but nobody can say which products, people or
  periods cause them.

- No view of growth by category, town or retailer type to guide next
  year's plan.

## Problem statement

*GreenLeaf management cannot see reliable sales, returns and target
performance by salesperson, product, town and period, which delays
incentive payments and hides the causes of rising returns and uneven
growth.*

# 4. Business Objectives

| **ID** | **Objective**                                        | **Success measure**                                                               |
|--------|------------------------------------------------------|-----------------------------------------------------------------------------------|
| OBJ-01 | Create one trusted, reconciled dataset for 2024–2025 | All source records accounted for; every data issue logged with its treatment      |
| OBJ-02 | Standardise KPIs across Sales and Finance            | KPI definitions in Section 9 used in every report                                 |
| OBJ-03 | Automate the monthly incentive calculation           | Incentive per salesperson per month produced by formula, matching the slab policy |
| OBJ-04 | Explain the three leadership questions               | Each answered with numbers, a chart and a recommendation                          |
| OBJ-05 | Give management a one-page dashboard                 | Dashboard reviewed and accepted by the sponsor                                    |

# 5. Scope

## In scope

- All sheets in the 2024–2025 data extract supplied by GreenLeaf

- Data cleaning, transformation and documentation

- KPIs, incentive calculation, analysis and dashboard in Microsoft Excel
  (Power Query and Power Pivot allowed)

- Findings and recommendations

## Out of scope

- Changes to the field sales app or warehouse systems

- Data before January 2024 or after December 2025

- Payroll processing of incentives

- Forecasting and predictive models (planned for a later phase)

# 6. Stakeholders

| **Stakeholder**      | **Role**                      | **Interest in this project**                                    | **RACI** |
|----------------------|-------------------------------|-----------------------------------------------------------------|----------|
| Thomas Mathew        | Managing Director (sponsor)   | Overall growth, profitability, decisions on schemes             | A        |
| Meera Menon          | Head – Sales (business owner) | Salesperson performance, targets, incentives, retailer coverage | R        |
| Joseph Pillai        | Finance Manager               | Accurate net sales, returns value, incentive payout             | C        |
| Suresh Chandran      | Warehouse & Logistics Manager | Delivery performance, returns by reason                         | C        |
| Field sales team     | Salespersons                  | Fair and transparent incentive calculation                      | I        |
| Analytics consultant | Analyst (you)                 | Deliver the solution in this document                           | R        |

*R = Responsible, A = Accountable, C = Consulted, I = Informed.*

# 7. Key Business Questions

Leadership has asked for evidence-based answers to the following
questions. Q1–Q3 are the priority items raised in the last management
review.

| **ID** | **Question**                                                                                                                                         | **Raised by**   |
|--------|------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------|
| Q1     | One product appears to have stopped selling during 2025. Which product, from which month, and what share of sales did it contribute before?          | Thomas Mathew   |
| Q2     | Returns rose sharply for one salesperson in one quarter. Who, which quarter, which reasons, and what was the value lost?                             | Joseph Pillai   |
| Q3     | One category is growing much faster than the others in 2025. Which one, and is the growth spread across towns and retailer types?                    | Meera Menon     |
| Q4     | How dependent is GreenLeaf on its top 10 retailers?                                                                                                  | Thomas Mathew   |
| Q5     | How much do the peak seasons (Onam (August–September), the monsoon (June–September) and Christmas (December)) lift sales compared with other months? | Meera Menon     |
| Q6     | Which towns and retailer types are under-served relative to their potential?                                                                         | Meera Menon     |
| Q7     | Are deliveries on time, and where are late deliveries concentrated?                                                                                  | Suresh Chandran |

# 8. Business Requirements

Priority follows MoSCoW: Must have, Should have, Could have. All Must
items are required for sign-off.

| **ID** | **Requirement**                                                                                           | **Priority** | **Acceptance criteria**                                                                                                             |
|--------|-----------------------------------------------------------------------------------------------------------|--------------|-------------------------------------------------------------------------------------------------------------------------------------|
| BR-01  | Consolidate and clean all source sheets into analysis-ready tables without altering the original extract. | Must         | Raw file untouched; each issue logged (issue, how found, fix, records affected); record counts before/after reconciled.             |
| BR-02  | Treat missing values consistently.                                                                        | Must         | Every blank column classified as valid / recovered / filled by rule / excluded, with reason; excluded records counted and reported. |
| BR-03  | Value every order and derive time attributes.                                                             | Must         | Order value, year, month, quarter and delivery days present for every valid order; only Delivered orders counted as sales.          |
| BR-04  | Enrich orders with master data.                                                                           | Must         | Category, brand, cost, town, retailer type and salesperson name on every order using lookup formulas; zero unmatched keys.          |
| BR-05  | Value returns at the originating order's price and discount.                                              | Must         | Return value and return rate available by salesperson, product, reason and quarter.                                                 |
| BR-06  | Calculate monthly target achievement and incentive per salesperson.                                       | Must         | Achievement % and incentive follow the slab policy (BRL-07); 2025 payout total stated.                                              |
| BR-07  | Produce standard performance summaries.                                                                   | Must         | Sales by year, month, town, retailer type, category, product and salesperson; YoY growth; pivot tables refresh correctly.           |
| BR-08  | Answer the key business questions Q1–Q7.                                                                  | Must         | Each answer has a number, a supporting table or chart and a one-line recommendation.                                                |
| BR-09  | Build a one-page management dashboard.                                                                    | Must         | Meets Section 9.2; slicers drive all visuals; fits one screen.                                                                      |
| BR-10  | Make data preparation repeatable.                                                                         | Should       | Cleaning done as Power Query steps; tables related in the Data Model with measures for core KPIs.                                   |
| BR-11  | Summarise retailer feedback themes.                                                                       | Should       | Top themes with counts and link to low ratings; AI tools may be used if no personal data is shared and outputs are verified.        |
| BR-12  | Provide recommendations.                                                                                  | Must         | At least five recommendations, each tied to evidence.                                                                               |
| BR-13  | Document the solution.                                                                                    | Must         | Handover note: sources, issue log, KPI definitions, assumptions, AI usage.                                                          |
| BR-14  | Scenario planning: scheme discount needed for +15% sales next year.                                       | Could        | What-if sheet using Goal Seek or scenarios, with an executive summary.                                                              |
| BR-15  | Retailer analytical base table for future predictive work.                                                | Could        | One row per retailer: recency, frequency, value, return rate, delivery days, main category; data dictionary.                        |
| BR-16  | Database design for migrating this data to MySQL.                                                         | Could        | Normalised tables with keys and data types; one clean CSV per table.                                                                |
| BR-17  | Reusable calculation functions.                                                                           | Could        | Named LAMBDA functions for order value, return rate and incentive, documented with inputs, output and examples.                     |

# 9. Reporting and Dashboard Requirements

## Key performance indicators

| **KPI**                 | **Definition / formula**                                                | **Owner**    |
|-------------------------|-------------------------------------------------------------------------|--------------|
| Net sales               | Σ Cases × PricePerCase × (1 − SchemeDiscountPct), Delivered orders only | Finance      |
| Return value            | Σ CasesReturned × order PricePerCase × (1 − order SchemeDiscountPct)    | Finance      |
| Net sales after returns | Net sales − Return value                                                | Finance      |
| Return rate %           | Return value ÷ Net sales (also: returned orders ÷ delivered orders)     | Warehouse    |
| Gross margin %          | (Net sales − Σ Cases × CostPerCase) ÷ Net sales                         | Finance      |
| YoY growth %            | Net sales 2025 ÷ Net sales 2024 − 1                                     | MD           |
| Average delivery days   | Mean of DeliveryDate − OrderDate for delivered orders                   | Warehouse    |
| Late delivery %         | Delivered orders taking more than 3 days ÷ delivered orders             | Warehouse    |
| Target achievement %    | Actual net sales ÷ SalesTarget (by salesperson and month)               | Head – Sales |
| Incentive payout        | Σ Actual × IncentivePct from the slab table                             | Finance      |
| Average retailer rating | Mean of Rating, blanks excluded                                         | Head – Sales |

## Management dashboard

- Top row: Net sales after returns, YoY growth %, Return rate %, Average
  delivery days, 2025 target achievement % — each with a comparison to
  the prior year.

- Monthly sales trend for 2024 and 2025 with peak seasons visible.

- Category growth 2024 vs 2025; salesperson achievement vs target; top
  10 retailers.

- Slicers for Year, Category, Town and Salesperson, plus a timeline; all
  visuals connected.

- Insight-style chart titles, one accent colour, data period and refresh
  date shown.

# 10. Data Requirements

## Source data

GreenLeaf will supply one Excel workbook (the data extract) for the
period January 2024 – December 2025. Each analyst receives a personal
extract with the same structure.

| **Sheet**         | **Content**                          | **Grain**               | **Approx. records** |
|-------------------|--------------------------------------|-------------------------|---------------------|
| Orders            | Order lines booked by the field team | One row per order       | 4,300–5,300         |
| Retailers         | Retailer master                      | One row per retailer    | 197                 |
| SKUs              | Product master with prices and cost  | One row per product     | 14                  |
| Salespersons      | Field team master                    | One row per person      | 11                  |
| Returns           | Warehouse returns register           | One row per return note | 150–300             |
| Sales_Targets     | Monthly targets                      | Salesperson × month     | ≈ 264               |
| Incentive_Slabs   | Incentive policy bands               | One row per band        | 5                   |
| Retailer_Feedback | Retailer survey responses            | One row per response    | 120–200             |

## Data dictionary

**Orders**

| **Column**        | **Type** | **Description**                                      | **Example** |
|-------------------|----------|------------------------------------------------------|-------------|
| OrderID           | Text     | Unique order number generated by the field sales app | GLO-01234   |
| OrderDate         | Date     | Date the salesperson booked the order                | 2025-03-14  |
| RetailerID        | Text     | Retailer who placed the order (→ Retailers)          | R0045       |
| SKU               | Text     | Product ordered (→ SKUs)                             | GL-007      |
| Cases             | Number   | Number of cases ordered                              | 4           |
| PricePerCase      | Currency | List price per case at the time of order (₹)         | 540         |
| SchemeDiscountPct | Percent  | Trade scheme discount applied to the order           | 0.05        |
| SalespersonID     | Text     | Salesperson who booked the order (→ Salespersons)    | SP03        |
| DeliveryDate      | Date     | Date goods reached the retailer; blank if cancelled  | 2025-03-16  |
| Status            | Text     | Delivered or Cancelled                               | Delivered   |

**Retailers**

| **Column**   | **Type** | **Description**                                                     | **Example**    |
|--------------|----------|---------------------------------------------------------------------|----------------|
| RetailerID   | Text     | Unique retailer code                                                | R0045          |
| RetailerName | Text     | Trading name                                                        | Lakshmi Stores |
| Town         | Text     | Town served (one of the 8 towns in Kerala)                          | Alappuzha      |
| RetailerType | Text     | Hotel/Canteen, Kirana Store, Medical Store, Supermarket, Wholesaler | Kirana Store   |
| CreditDays   | Number   | Agreed credit period                                                | 15             |
| OnboardDate  | Date     | Date the retailer was onboarded                                     | 2021-06-12     |

**SKUs**

| **Column**       | **Type** | **Description**                                | **Example**                |
|------------------|----------|------------------------------------------------|----------------------------|
| SKU              | Text     | Product code                                   | GL-007                     |
| Description      | Text     | Brand + category                               | BrightNest Air Freshener   |
| Category / Brand | Text     | Product category and brand                     | Air Freshener / BrightNest |
| UnitsPerCase     | Number   | Consumer units in one case                     | 24                         |
| CostPerCase      | Currency | GreenLeaf purchase cost per case (₹)           | 455.20                     |
| PricePerCase     | Currency | Current list price per case — master price (₹) | 540                        |

**Salespersons**

| **Column**    | **Type** | **Description**       | **Example** |
|---------------|----------|-----------------------|-------------|
| SalespersonID | Text     | Employee code         | SP03        |
| Name          | Text     | Full name             | —           |
| Territory     | Text     | Home town / territory | Kannur      |
| JoinDate      | Date     | Date of joining       | 2019-08-01  |

**Returns**

| **Column**    | **Type** | **Description**                                                                       | **Example** |
|---------------|----------|---------------------------------------------------------------------------------------|-------------|
| ReturnID      | Text     | Warehouse return note number                                                          | RT-0101     |
| OrderID       | Text     | Original order (→ Orders)                                                             | GLO-01234   |
| SKU           | Text     | Product returned                                                                      | GL-007      |
| CasesReturned | Number   | Cases received back                                                                   | 2           |
| Reason        | Text     | Damaged in transit, Near expiry, Wrong SKU delivered, Excess stock, Quality complaint | Near expiry |
| ReturnDate    | Date     | Date received at the warehouse                                                        | 2025-04-02  |

**Sales_Targets**

| **Column**    | **Type**       | **Description**          | **Example** |
|---------------|----------------|--------------------------|-------------|
| SalespersonID | Text           | Salesperson              | SP03        |
| Month         | Text (yyyy-mm) | Target month             | 2025-03     |
| SalesTarget   | Currency       | Monthly sales target (₹) | 385000      |

**Incentive_Slabs**

| **Column**      | **Type** | **Description**                              | **Example** |
|-----------------|----------|----------------------------------------------|-------------|
| AchievementFrom | Percent  | Lower bound of the achievement band          | 0.90        |
| IncentivePct    | Percent  | Incentive as % of actual sales for that band | 0.02        |

**Retailer_Feedback**

| **Column**   | **Type**   | **Description**                  | **Example**           |
|--------------|------------|----------------------------------|-----------------------|
| FeedbackID   | Text       | Survey response number           | F0012                 |
| RetailerID   | Text       | Retailer (→ Retailers)           | R0045                 |
| FeedbackDate | Date       | Date of survey                   | 2025-01-20            |
| Rating       | Number 1–5 | Satisfaction score; may be blank | 4                     |
| Comment      | Text       | Free-text comment                | Delivery was on time. |

# 11. Business Rules

| **ID** | **Rule**                                                                                                                                                       |
|--------|----------------------------------------------------------------------------------------------------------------------------------------------------------------|
| BRL-01 | Order value = Cases × PricePerCase × (1 − SchemeDiscountPct).                                                                                                  |
| BRL-02 | Only orders with Status = Delivered count as sales. Cancelled orders are kept for the cancellation KPI; their blank DeliveryDate is valid.                     |
| BRL-03 | PricePerCase must equal the SKU master price. Any other value, or a blank, is a keying error and is replaced with the master price.                            |
| BRL-04 | A blank SchemeDiscountPct means no scheme was applied (0%).                                                                                                    |
| BRL-05 | A delivered order without a case quantity cannot be valued; it is excluded from sales KPIs and the number excluded is reported.                                |
| BRL-06 | Returns are valued at the originating order's price and discount, not the current price.                                                                       |
| BRL-07 | Incentive slab (achievement → incentive % of actual sales): 0%+ → 0.0%; 80%+ → 1.0%; 90%+ → 2.0%; 100%+ → 3.5%; 110%+ → 5.0%.                                  |
| BRL-08 | Towns are reported using their current official names; retailers with no town are reported as 'Unknown'.                                                       |
| BRL-09 | A return with no reason is reported as 'Not recorded'. A feedback response with no rating stays blank and is excluded from averages (never treated as 0).      |
| BRL-10 | Orders with no salesperson are assigned by a documented rule agreed with the Head – Sales (e.g. the retailer's usual salesperson) or reported as 'Unassigned'. |

# 12. Known Data Quality Observations

The following issues were reported by users during requirement
interviews. The list is not exhaustive: the analyst is expected to
profile all data independently, log every issue found and agree the
treatment of each with the business owner before analysis.

| **Reported by**   | **Observation**                                                                                               |
|-------------------|---------------------------------------------------------------------------------------------------------------|
| Sales coordinator | The field app sometimes syncs the same order twice when the network drops.                                    |
| Sales coordinator | Product codes were keyed manually in some months, so formats vary (case, spaces, missing hyphen).             |
| Head – Sales      | Order status was free text before the app update; spellings and spaces vary.                                  |
| Finance           | A few prices were keyed incorrectly by the back office, some about ten times too high; some prices are blank. |
| Finance           | Case quantities were sometimes typed with text (e.g. '5 cases'), and a few delivered orders have no quantity. |
| IT support        | Order dates come from two systems, so some are stored as text in different formats.                           |
| Sales coordinator | The scheme discount is often left blank when there was no scheme; the salesperson is missing on some orders.  |
| Warehouse         | Town names are typed differently by staff, including old names; a few retailers have no town recorded.        |
| Warehouse         | The reason for a return is not always recorded.                                                               |
| Head – Sales      | Some survey forms have a comment but no rating.                                                               |

# 13. Assumptions, Constraints and Dependencies

## Assumptions

- The extract is complete for the period; no orders are missing at
  source.

- Targets and slab policy in the extract are final for both years.

- Master price in the SKU sheet was valid throughout the period.

## Constraints

- Solution must work in Microsoft Excel 2019 or Microsoft 365 without
  add-ins other than Power Query and Power Pivot.

- No customer or retailer personal data may be pasted into public AI
  tools.

- Timeline as per Section 15.

## Dependencies

- Head – Sales available to agree the rule for missing salesperson IDs
  (BRL-10).

- Finance to confirm the incentive slab interpretation before payout
  figures are finalised.

# 14. Non-Functional Requirements

| **ID** | **Area**        | **Requirement**                                                                                     |
|--------|-----------------|-----------------------------------------------------------------------------------------------------|
| NFR-01 | Usability       | Dashboard readable on one laptop screen without scrolling; consistent number formats (₹, %, dates). |
| NFR-02 | Maintainability | Formulas use Excel Tables and structured references; no hard-coded values in calculations.          |
| NFR-03 | Refresh         | Adding next month's extract should require only a refresh (Power Query) or pasting into the tables. |
| NFR-04 | Traceability    | Every KPI traceable to its source columns; issue log and assumptions included.                      |
| NFR-05 | Version control | Work submitted through the agreed Git repository with dated commits.                                |

# 15. Deliverables and Timeline

| **Milestone**              | **Deliverable**                                                                | **Due** |
|----------------------------|--------------------------------------------------------------------------------|---------|
| M1 Kick-off                | BRD walkthrough; data extract received                                         | Day 1   |
| M2 Data preparation        | Cleaned tables, issue log, missing-value treatment (BR-01, BR-02)              | Day 2   |
| M3 Calculated metrics      | Order valuation and summaries (BR-03, BR-07 part)                              | Day 3   |
| M4 Enrichment & incentives | Lookups, returns valuation, incentives (BR-04 – BR-06)                         | Day 4   |
| M5 Analysis pack           | Pivot analysis and answers to Q1–Q7 (BR-07, BR-08)                             | Day 5   |
| M6 Dashboard review        | Dashboard and feedback themes (BR-09 – BR-11)                                  | Day 6   |
| M7 Final handover          | Final workbook, documentation, recommendations (BR-12, BR-13 + one Could item) | Day 8   |

# 16. Acceptance and Sign-off

- All Must-have requirements met and demonstrated in a walkthrough.

- KPI totals reconcile with the business owner's control figures.

- Issue log and assumptions reviewed and accepted.

- Dashboard accepted by the sponsor.

| **Name**      | **Role**          | **Decision** | **Date** |
|---------------|-------------------|--------------|----------|
| Thomas Mathew | Managing Director |              |          |
| Meera Menon   | Head – Sales      |              |          |

# Appendix A — Glossary

| **Term**      | **Meaning**                                      |
|---------------|--------------------------------------------------|
| Case          | Shipping unit containing several consumer units  |
| Scheme        | Trade discount offered to retailers for a period |
| Kirana store  | Neighbourhood grocery shop                       |
| Achievement % | Actual sales as a percentage of target           |
| SKU           | Stock-keeping unit — one distinct product        |
| YoY           | Year on year                                     |

# Appendix B — Programme Mapping (for trainees)

This appendix is not part of the client document. It maps the
requirements to the training schedule.

| **Day** | **Work on**                                            | **Submit to (your repo)** |
|---------|--------------------------------------------------------|---------------------------|
| 1       | BR-01, BR-02 — clean, profile blanks, issue log        | 01-excel/day-01/          |
| 2       | BR-03, BR-07 (formula summaries)                       | 01-excel/day-02/          |
| 3       | BR-04 – BR-06 — lookups, returns, incentives           | 01-excel/day-03/          |
| 4       | BR-07, BR-08 — pivots, Q1–Q7                           | 01-excel/day-04/          |
| 5       | BR-09 – BR-11 — dashboard, Power Query/Pivot, feedback | 01-excel/day-05/          |
| 6–8     | BR-12, BR-13 + track item — final submission           | 01-excel/project/         |

**Career-track extension:** deliver the Could-have requirement that
matches your track — Data Analyst → BR-14 · AI/ML Engineer → BR-15 · SQL
/ Database Developer → BR-16 · Software / Backend Developer → BR-17.
