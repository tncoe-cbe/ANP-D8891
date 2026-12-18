**UrbanBasket Retail Pvt. Ltd.**

Business Requirements Document

Store & Category Performance Analytics — Excel Reporting Solution

| **Item**       | **Detail**                                                          |
|----------------|---------------------------------------------------------------------|
| Document ID    | UB-BRD-2026-01                                                      |
| Version        | 1.0 (Approved)                                                      |
| Date           | 18 December 2026                                                    |
| Prepared by    | Priya Srinivasan, Business Analyst                                  |
| Approved by    | Rajesh Krishnan, Managing Director                                  |
| Classification | Internal — shared with the analytics consultant for this engagement |

*Fictional company and data, created for the PCGAI analytics training
programme.*

# Document Control

## Version history

| **Version** | **Date**    | **Author**                         | **Change**                                    |
|-------------|-------------|------------------------------------|-----------------------------------------------|
| 0.1         | 02 Dec 2026 | Priya Srinivasan, Business Analyst | First draft after stakeholder interviews      |
| 0.2         | 09 Dec 2026 | Priya Srinivasan, Business Analyst | Incorporated review comments from Divya Raman |
| 1.0         | 18 Dec 2026 | Priya Srinivasan, Business Analyst | Approved for analysis                         |

## Approvals

| **Role**        | **Name**                                 | **Signature / Date**   |
|-----------------|------------------------------------------|------------------------|
| Project sponsor | Rajesh Krishnan, Managing Director       | Approved — 18 Dec 2026 |
| Business owner  | Divya Raman, Head – Category & Marketing | Approved — 18 Dec 2026 |
| Prepared by     | Priya Srinivasan, Business Analyst       | —                      |

## Distribution

Rajesh Krishnan, Managing Director; Divya Raman, Head – Category &
Marketing; Vignesh Iyer, Finance Controller; Arjun Reddy, Regional
Operations Manager; store managers; analytics consultant.

## Contents

# 1. Executive Summary

UrbanBasket operates 12 supermarkets in five South Indian cities. Store
sales exports, product and customer masters, promotions and store
targets are kept in separate sheets, and the leadership team has no
trusted view of performance across stores, categories and promotions.

This document defines the requirements for an Excel-based analytics
solution for January 2024 – December 2025: a cleaned dataset, standard
KPIs, store-versus-target tracking, promotion and customer analysis, a
one-page dashboard and written insights.

# 2. Business Background

Founded in 2016 in Chennai, UrbanBasket runs three store formats —
Hypermarket, Supermarket and Express — in Chennai, Bengaluru, Hyderabad,
Coimbatore and Kochi. It sells 73 products across eight categories to
walk-in and loyalty customers, in-store and online.

Seasonal demand peaks at Pongal (January), in summer for beverages
(April–May) and at Diwali (October–November). The loyalty programme has
Silver, Gold and Platinum tiers; points are awarded on bill value.

| **Fact**           | **Value**                                                                          |
|--------------------|------------------------------------------------------------------------------------|
| Head office        | Chennai, Tamil Nadu                                                                |
| Stores             | 12 (3 Hypermarket, 3 Supermarket, 6 Express)                                       |
| Cities             | Chennai, Bengaluru, Hyderabad, Coimbatore, Kochi                                   |
| Categories         | Staples, Dairy, Beverages, Snacks, Personal Care, Home Care, Fresh Produce, Frozen |
| Products           | 73                                                                                 |
| Loyalty customers  | About 1,500                                                                        |
| Promotions 2024–25 | 10 seasonal and festival promotions                                                |
| Payment modes      | UPI, Cash, Card, Wallet                                                            |

# 3. Current State and Problem Statement

## How reporting works today

- Each store's POS exports line-level sales monthly to Excel.

- Product, store and customer masters are maintained by different teams.

- Store revenue targets are set by Finance in a separate sheet.

- Customer feedback is collected on tablets at the exit and not
  analysed.

## Pain points

- Store totals differ between Operations and Finance because of
  duplicate POS syncs and keying errors.

- Promotions are repeated without knowing whether they improved sales or
  margin.

- Store managers do not see monthly performance against target.

- Complaints are not tracked by store or theme.

## Problem statement

*UrbanBasket leadership cannot see reliable revenue, margin and target
performance by store, category and period, or the effect of promotions
and customer experience, because the underlying data is not clean,
connected or summarised.*

# 4. Business Objectives

| **ID** | **Objective**                                  | **Success measure**                                   |
|--------|------------------------------------------------|-------------------------------------------------------|
| OBJ-01 | Create one trusted sales dataset for 2024–2025 | All records reconciled; every issue logged            |
| OBJ-02 | Measure store and category performance         | Sales, margin and growth by store, category and month |
| OBJ-03 | Track stores against target                    | Achievement % by store and month                      |
| OBJ-04 | Evaluate promotions and customer experience    | Promotion impact and feedback themes reported         |
| OBJ-05 | One-page management dashboard                  | Accepted by the sponsor                               |

# 5. Scope

## In scope

- All sheets in the UrbanBasket 2024–2025 extract

- Data cleaning, transformation and documentation

- KPIs, analysis and dashboard in Microsoft Excel (Power Query and Power
  Pivot allowed)

- Findings and recommendations

## Out of scope

- Changes to POS or loyalty systems

- Inventory and supplier analysis

- Individual customer marketing lists

- Forecasting (later phase)

# 6. Stakeholders

| **Stakeholder**      | **Role**                            | **Interest in this project**            | **RACI** |
|----------------------|-------------------------------------|-----------------------------------------|----------|
| Rajesh Krishnan      | Managing Director (sponsor)         | Growth, margin, store network decisions | A        |
| Divya Raman          | Head – Category & Marketing (owner) | Category mix, promotions, loyalty       | R        |
| Vignesh Iyer         | Finance Controller                  | Reconciled revenue and margin, targets  | C        |
| Arjun Reddy          | Regional Operations Manager         | Store performance, customer complaints  | C        |
| Store managers       | Store managers                      | Their store vs target                   | I        |
| Analytics consultant | Analyst (you)                       | Deliver the solution                    | R        |

*R = Responsible, A = Accountable, C = Consulted, I = Informed.*

# 7. Key Business Questions

Leadership has asked for evidence-based answers to the following
questions. Q1–Q3 are the priority items raised in the last management
review.

| **ID** | **Question**                                                                                  | **Raised by**               |
|--------|-----------------------------------------------------------------------------------------------|-----------------------------|
| Q1     | Which stores and categories drive revenue and margin, and which grew least from 2024 to 2025? | Managing Director           |
| Q2     | Do promotions increase basket value and margin, or only volume?                               | Head – Category & Marketing |
| Q3     | How have payment modes and the online channel shifted between 2024 and 2025?                  | Finance Controller          |
| Q4     | Which stores miss their monthly targets most often?                                           | Regional Operations Manager |
| Q5     | Which store has the weakest customer feedback, and what are the main complaints?              | Regional Operations Manager |
| Q6     | How does bill value differ by loyalty band, and how many points are we awarding?              | Head – Category & Marketing |
| Q7     | Which months and categories are most seasonal?                                                | Managing Director           |

# 8. Business Requirements

Priority follows MoSCoW: Must have, Should have, Could have. All Must
items are required for sign-off.

| **ID** | **Requirement**                                                                | **Priority** | **Acceptance criteria**                                                                           |
|--------|--------------------------------------------------------------------------------|--------------|---------------------------------------------------------------------------------------------------|
| BR-01  | Consolidate and clean all source sheets without altering the original extract. | Must         | Issue log (issue, how found, fix, records affected); record counts reconciled.                    |
| BR-02  | Treat missing values consistently.                                             | Must         | Every blank classified valid / recovered / filled / excluded with reason; excluded lines counted. |
| BR-03  | Value every sales line and derive time attributes.                             | Must         | Net value, year, month, quarter, weekday and line type (sale/return) on every valid line.         |
| BR-04  | Enrich sales with product, store and promotion data.                           | Must         | Category, product name, cost, MRP, city and format on every line; zero unmatched keys.            |
| BR-05  | Correct pricing errors.                                                        | Must         | Unit price equals MRP for every line after correction; corrections counted.                       |
| BR-06  | Calculate margin and loyalty bands.                                            | Must         | Margin per line; bill value and loyalty band per invoice using the slab table.                    |
| BR-07  | Produce standard performance summaries.                                        | Must         | Sales and margin by store, city, category, month, product; YoY growth; payment and channel mix.   |
| BR-08  | Track store performance against target.                                        | Must         | Achievement % by store and month and for 2025.                                                    |
| BR-09  | Answer the key business questions Q1–Q7.                                       | Must         | Each answer with numbers, a chart or table and a recommendation.                                  |
| BR-10  | Build a one-page management dashboard.                                         | Must         | Meets Section 9.2; slicers and timeline drive all visuals.                                        |
| BR-11  | Make preparation repeatable.                                                   | Should       | Power Query cleaning steps; Data Model relationships and measures.                                |
| BR-12  | Summarise customer feedback themes.                                            | Should       | Themes with counts by store; AI tools allowed without personal data, outputs verified.            |
| BR-13  | Document the solution and recommendations.                                     | Must         | Handover note with sources, issue log, KPI definitions, assumptions and five recommendations.     |

# 9. Reporting and Dashboard Requirements

## Key performance indicators

| **KPI**              | **Definition / formula**                        | **Owner**  |
|----------------------|-------------------------------------------------|------------|
| Net sales            | Σ Quantity × UnitPrice × (1 − DiscountPct)      | Finance    |
| Gross margin %       | (Net sales − Σ Quantity × UnitCost) ÷ Net sales | Finance    |
| Invoices             | Distinct InvoiceNo                              | Operations |
| Average bill value   | Net sales ÷ Invoices                            | Marketing  |
| YoY growth %         | Net sales 2025 ÷ Net sales 2024 − 1             | MD         |
| Target achievement % | Actual net sales ÷ RevenueTarget                | Finance    |
| Return rate %        | Lines with negative quantity ÷ all lines        | Operations |
| Average rating       | Mean of Rating by store, blanks excluded        | Operations |

## Management dashboard

- KPI cards: Net sales, Gross margin %, Invoices, Average bill value,
  YoY growth %, each with prior-year comparison.

- Monthly trend; sales by category; store vs target; top 10 products.

- Slicers for Year, City, Category and a timeline on InvoiceDate,
  connected to all visuals.

- Insight-style titles, consistent colours, data period and refresh
  date.

# 10. Data Requirements

## Source data

One Excel workbook covering January 2024 – December 2025, shared with
all analysts.

| **Sheet**          | **Content**             | **Grain**             | **Approx. records** |
|--------------------|-------------------------|-----------------------|---------------------|
| Sales_Transactions | POS invoice lines       | One row per line      | 15,100              |
| Products           | Product master          | One row per product   | 73                  |
| Stores             | Store master            | One row per store     | 12                  |
| Customers          | Loyalty customers       | One row per customer  | 1,500               |
| Promotions         | Promotion calendar      | One row per promotion | 10                  |
| Customer_Feedback  | Exit survey             | One row per response  | 320                 |
| Store_Targets      | Monthly revenue targets | Store × month         | 288                 |
| Loyalty_Slabs      | Points policy           | One row per band      | 5                   |

## Data dictionary

**Sales_Transactions**

| **Column**  | **Type** | **Description**                                | **Example** |
|-------------|----------|------------------------------------------------|-------------|
| InvoiceNo   | Text     | POS invoice number (one invoice, many lines)   | INV104512   |
| InvoiceDate | Date     | Date of sale                                   | 2025-10-21  |
| StoreID     | Text     | Store (→ Stores)                               | UB-S03      |
| CustomerID  | Text     | Loyalty customer; blank = walk-in              | UB-C00451   |
| ProductCode | Text     | Product (→ Products)                           | UB-P0012    |
| Quantity    | Number   | Units sold; negative = return                  | 2           |
| UnitPrice   | Currency | Selling price per unit (₹) — should equal MRP  | 85          |
| DiscountPct | Percent  | Promotion discount on the line                 | 0.10        |
| PromoCode   | Text     | Promotion applied (→ Promotions); blank = none | DIWALI25    |
| PaymentMode | Text     | UPI, Cash, Card, Wallet                        | UPI         |
| Channel     | Text     | In-store or Online                             | In-store    |

**Products**

| **Column**       | **Type** | **Description**            | **Example**          |
|------------------|----------|----------------------------|----------------------|
| ProductCode      | Text     | Product code               | UB-P0012             |
| ProductName      | Text     | Brand + item               | DairyDay Paneer 200g |
| Category / Brand | Text     | Category and brand         | Dairy / DairyDay     |
| MRP              | Currency | Maximum retail price (₹)   | 95                   |
| UnitCost         | Currency | Purchase cost per unit (₹) | 74.10                |

**Stores**

| **Column**                       | **Type** | **Description**                   | **Example**          |
|----------------------------------|----------|-----------------------------------|----------------------|
| StoreID                          | Text     | Store code                        | UB-S03               |
| StoreName                        | Text     | Store name                        | UrbanBasket T Nagar  |
| City / State                     | Text     | Location                          | Chennai / Tamil Nadu |
| Format                           | Text     | Hypermarket, Supermarket, Express | Hypermarket          |
| OpenDate, AreaSqft, StoreManager | Mixed    | Store attributes                  | —                    |

**Customers**

| **Column**                  | **Type** | **Description**                  | **Example** |
|-----------------------------|----------|----------------------------------|-------------|
| CustomerID                  | Text     | Loyalty ID                       | UB-C00451   |
| FirstName, LastName, Gender | Text     | Customer details (personal data) | —           |
| City                        | Text     | Home city                        | Bengaluru   |
| JoinDate                    | Date     | Loyalty enrolment date           | 2023-05-02  |
| LoyaltyTier                 | Text     | Silver, Gold, Platinum           | Gold        |
| Phone, Email                | Text     | Contact details (personal data)  | —           |

**Promotions**

| **Column**          | **Type** | **Description**           | **Example**                |
|---------------------|----------|---------------------------|----------------------------|
| PromoCode           | Text     | Promotion code            | DIWALI25                   |
| PromoName, Category | Text     | Name and category covered | Diwali Dhamaka / Home Care |
| StartDate, EndDate  | Date     | Promotion window          | 2025-10-10 – 2025-10-25    |
| DiscountPct         | Percent  | Discount offered          | 0.15                       |

**Customer_Feedback**

| **Column**   | **Type**   | **Description**     | **Example**                    |
|--------------|------------|---------------------|--------------------------------|
| FeedbackID   | Text       | Response number     | FB0101                         |
| FeedbackDate | Date       | Date                | 2025-02-11                     |
| StoreID      | Text       | Store               | UB-S05                         |
| Rating       | Number 1–5 | Score; may be blank | 2                              |
| Comment      | Text       | Free text           | Long queue at billing counter. |

**Store_Targets**

| **Column**    | **Type**       | **Description**            | **Example** |
|---------------|----------------|----------------------------|-------------|
| StoreID       | Text           | Store                      | UB-S03      |
| Month         | Text (yyyy-mm) | Target month               | 2025-10     |
| RevenueTarget | Currency       | Monthly revenue target (₹) | 62000       |

**Loyalty_Slabs**

| **Column**    | **Type** | **Description**                    | **Example** |
|---------------|----------|------------------------------------|-------------|
| BillValueFrom | Currency | Lower bound of bill value band (₹) | 1000        |
| PointsPct     | Percent  | Points as % of bill value          | 0.02        |
| Band          | Text     | Band name                          | Silver      |

# 11. Business Rules

| **ID** | **Rule**                                                                                                                   |
|--------|----------------------------------------------------------------------------------------------------------------------------|
| BRL-01 | Net line value = Quantity × UnitPrice × (1 − DiscountPct).                                                                 |
| BRL-02 | Negative quantity is a return and reduces sales; it is kept.                                                               |
| BRL-03 | UnitPrice must equal the product's MRP; any other value or a blank is corrected to MRP.                                    |
| BRL-04 | Blank DiscountPct = 0 when there is no PromoCode; otherwise the promotion's DiscountPct.                                   |
| BRL-05 | Blank CustomerID = walk-in customer; blank PromoCode = no promotion (both valid).                                          |
| BRL-06 | A blank StoreID is recovered from another line of the same invoice (one invoice belongs to one store).                     |
| BRL-07 | A line without a quantity cannot be valued; it is excluded from sales KPIs and the count reported.                         |
| BRL-08 | Cities are reported by current names (Bengaluru, Kochi, Chennai, Hyderabad, Coimbatore); unknown city or tier = 'Unknown'. |
| BRL-09 | A blank rating stays blank and is excluded from averages.                                                                  |
| BRL-10 | Loyalty band is assigned on total bill value per invoice using the slab table (approximate match).                         |

# 12. Known Data Quality Observations

The following issues were reported by users during requirement
interviews. The list is not exhaustive: the analyst is expected to
profile all data independently, log every issue found and agree the
treatment of each with the business owner before analysis.

| **Reported by** | **Observation**                                                                                                                 |
|-----------------|---------------------------------------------------------------------------------------------------------------------------------|
| IT / POS lead   | POS terminals occasionally sync the same lines twice.                                                                           |
| Store managers  | Cashiers type payment modes differently (upi, UPI, Upi).                                                                        |
| IT / POS lead   | Product codes from older terminals have different case, spaces or no hyphen.                                                    |
| Finance         | Some unit prices were keyed about ten times too high; some prices and discounts are blank.                                      |
| IT / POS lead   | A few quantities and dates were exported as text; a few lines have no quantity or store.                                        |
| Marketing       | Customer names, phone numbers and cities are typed inconsistently (old city names, +91, spaces); some tiers and emails missing. |
| Category team   | A few products have no category in the master.                                                                                  |
| Operations      | Some feedback has a comment but no rating.                                                                                      |

# 13. Assumptions, Constraints and Dependencies

## Assumptions

- The extract is complete for the period.

- MRP in the product master was valid for the whole period.

- Targets are final.

## Constraints

- Microsoft Excel 2019 or Microsoft 365; Power Query and Power Pivot
  allowed.

- Customer personal data must not be pasted into public AI tools.

- Timeline per Section 15.

## Dependencies

- Finance to confirm target figures.

- Operations to confirm treatment of lines without quantity.

# 14. Non-Functional Requirements

| **ID** | **Area**        | **Requirement**                                               |
|--------|-----------------|---------------------------------------------------------------|
| NFR-01 | Usability       | Dashboard fits one screen; consistent formats.                |
| NFR-02 | Maintainability | Excel Tables and structured references; no hard-coded values. |
| NFR-03 | Refresh         | New month added by refresh or paste.                          |
| NFR-04 | Traceability    | KPIs traceable to source; issue log included.                 |

# 15. Deliverables and Timeline

| **Milestone**       | **Deliverable**                          | **Due** |
|---------------------|------------------------------------------|---------|
| M1 Kick-off         | BRD walkthrough                          | Day 1   |
| M2 Data preparation | Cleaned tables, issue log (BR-01, BR-02) | Day 1   |
| M3 Calculations     | BR-03 and summaries                      | Day 2   |
| M4 Enrichment       | BR-04 – BR-06                            | Day 3   |
| M5 Analysis         | BR-07 – BR-09                            | Day 4   |
| M6 Dashboard        | BR-10 – BR-12                            | Day 5   |
| M7 Handover         | BR-13 and walkthrough                    | Day 6   |

# 16. Acceptance and Sign-off

- All Must-have requirements demonstrated.

- KPI totals reconcile with Finance control figures.

- Dashboard accepted by the sponsor.

| **Name**        | **Role**                    | **Decision** | **Date** |
|-----------------|-----------------------------|--------------|----------|
| Rajesh Krishnan | Managing Director           |              |          |
| Divya Raman     | Head – Category & Marketing |              |          |

# Appendix A — Glossary

| **Term**   | **Meaning**                      |
|------------|----------------------------------|
| MRP        | Maximum retail price             |
| Walk-in    | Customer without a loyalty ID    |
| Bill value | Total net value of one invoice   |
| Express    | Small-format neighbourhood store |
| YoY        | Year on year                     |

# Appendix B — Programme Mapping (for trainees)

This appendix is not part of the client document. It maps the
requirements to the training schedule.

| **Day** | **Work on**              | **Submit to (your repo)** |
|---------|--------------------------|---------------------------|
| 1       | BR-01, BR-02             | guided practice in class  |
| 2       | BR-03, BR-07 (formulas)  | guided practice in class  |
| 3       | BR-04 – BR-06            | guided practice in class  |
| 4       | BR-07 – BR-09            | guided practice in class  |
| 5       | BR-10 – BR-12            | guided practice in class  |
| 6       | BR-13 — full walkthrough | guided practice in class  |

**Career-track extension:** deliver the Could-have requirement that
matches your track — not applicable — UrbanBasket is the shared in-class
case; track extensions are in your GreenLeaf BRD.
