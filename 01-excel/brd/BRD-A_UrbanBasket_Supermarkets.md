---
title: "UrbanBasket Supermarkets — Business Requirements Document (BRD-A)"
subtitle: "Module 1: Advanced Excel Essentials | Retail & FMCG | Guided practice in session"
---

# 1. Document purpose

This BRD defines the business context, data, analysis requirements, KPIs and deliverables for the UrbanBasket retail analytics project. It is used **in every Excel session (Days 1–6)**: the trainer demonstrates each topic on this dataset and trainees follow along step by step.

# 2. Business background

UrbanBasket is a South Indian supermarket chain with **12 stores in 5 cities** (Chennai, Bengaluru, Hyderabad, Coimbatore, Kochi) across three formats: Hypermarket, Supermarket and Express. It sells about 70 products across 8 categories — Staples, Dairy, Beverages, Snacks, Personal Care, Home Care, Fresh Produce and Frozen — to walk-in and loyalty customers, in-store and online.

# 3. Current situation and business problem

Each store sends a raw sales export every month. The files have inconsistent product codes, payment modes typed differently by each cashier, dates stored as text, duplicate rows from a POS sync issue and a few wrongly keyed prices. Management currently has no single, trusted view of performance.

**Problem statement:** The leadership team cannot answer basic questions — *Which stores and categories drive revenue and margin? Are promotions working? Are stores meeting targets? What are customers complaining about?* — because the data is not clean, joined or summarised.

# 4. Objectives

1. Clean and standardise two years of sales data (Jan 2024 – Dec 2025) into a trusted table.
2. Calculate revenue, margin and bill-level metrics with formulas.
3. Enrich transactions with product, store and promotion details using lookups.
4. Summarise performance with pivot tables and charts.
5. Build a one-page management dashboard with KPIs and slicers.
6. Use AI assistants to speed up cleaning, formulas and the written summary — and verify their output.

# 5. Stakeholders

| Stakeholder | Needs |
|---|---|
| Managing Director | One-page view: revenue, growth, margin, target achievement |
| Category Head | Category and product performance, promotion impact |
| Regional Operations Manager | Store comparison, store vs target, customer complaints by store |
| Marketing Manager | Promotion effectiveness, loyalty tier behaviour, payment and channel mix |

# 6. Data scope

File: `UrbanBasket_Raw_Data.xlsx`

| Sheet | Rows (approx.) | Key columns | Notes |
|---|---|---|---|
| Sales_Transactions | 15,400 | InvoiceNo, InvoiceDate, StoreID, CustomerID, ProductCode, Quantity, UnitPrice, DiscountPct, PromoCode, PaymentMode, Channel | One row per invoice line. Revenue is **not** given |
| Products | 73 | ProductCode, ProductName, Category, Brand, MRP, UnitCost | Master |
| Stores | 12 | StoreID, StoreName, City, State, Format, OpenDate, AreaSqft, StoreManager | Master |
| Customers | 1,500 | CustomerID, names, Gender, City, JoinDate, LoyaltyTier, Phone, Email | Master |
| Promotions | 10 | PromoCode, PromoName, Category, StartDate, EndDate, DiscountPct | Festival and seasonal offers |
| Customer_Feedback | 320 | FeedbackID, FeedbackDate, StoreID, Rating (1–5), Comment | Free text — used for AI summarisation |
| Store_Targets | 288 | StoreID, Month (yyyy-mm), RevenueTarget | 12 stores × 24 months |
| Loyalty_Slabs | 5 | BillValueFrom, PointsPct, Band | Approximate-match lookup table |

**Relationships:** Sales_Transactions → Products (ProductCode), → Stores (StoreID), → Customers (CustomerID, blank = walk-in), → Promotions (PromoCode). Store_Targets joins on StoreID + Month.

**Business rules**

- Net line value = Quantity × UnitPrice × (1 − DiscountPct)
- Line cost = Quantity × UnitCost (from Products); Gross margin = Net value − Cost
- Negative quantity = product return (keep it; it reduces revenue)
- Blank CustomerID = walk-in customer (valid)
- UnitPrice should equal the product's MRP; any other value (or a blank) is a keying error — use MRP
- Blank DiscountPct = 0 when there is no PromoCode; otherwise the promotion's DiscountPct
- Blank PromoCode = no promotion (valid)
- A line with a blank Quantity cannot be valued — exclude it from sales KPIs and report how many were excluded

# 7. Known data-quality issues (to find and fix)

Trainees must find these issues themselves; the counts are in the trainer answer key.

- Product codes with extra spaces, lower case or a missing hyphen
- Payment modes typed differently (`upi`, `UPI `, `Upi`)
- Quantities stored as text
- Invoice dates stored as text (`dd-mm-yyyy`)
- Unit prices keyed 10× too high
- Exact duplicate rows
- Customers: name case, phone formats (+91, spaces, leading 0), missing emails, duplicate customers
- Products: extra spaces in names; a few products with no Category

**Missing values — decide for each: recover, fill by rule, keep blank, or exclude**

| Column | Recover / treat by |
|---|---|
| Sales: UnitPrice blank | Look up MRP from Products |
| Sales: DiscountPct blank | 0 if PromoCode blank, else the promotion's DiscountPct |
| Sales: StoreID blank | Same InvoiceNo always has one store — take it from another line of that invoice |
| Sales: Quantity blank | Cannot be recovered — exclude from KPIs, report the count |
| Sales: CustomerID / PromoCode blank | Valid (walk-in / no promotion) — keep |
| Customers: City / LoyaltyTier blank | Fill "Unknown" — do not guess a tier |
| Customers: City spellings (Bangalore, Cochin, Madras, Hyd, Kovai) | Standardise to current names |
| Products: Category blank | Infer from the product name and document it |
| Feedback: Rating blank | Keep blank — never 0 (AVERAGE ignores blanks) |

# 8. Analysis requirements (by day)

| # | Requirement | Day |
|---|---|---|
| A1 | Convert every sheet to an Excel Table, freeze headers, apply consistent number/date formats, name sheets clearly | 1 |
| A2 | Remove duplicates; standardise ProductCode, PaymentMode, City (TRIM, UPPER/PROPER, SUBSTITUTE); convert text numbers and text dates; profile every blank and classify it (valid / recover / fill / exclude) | 1 |
| A3 | Add NetValue, Year, Month, Quarter, Weekday columns with formulas (Cost and Margin follow on Day 3 once UnitCost is looked up) | 2 |
| A4 | Flag returns, weekend sales and high-value lines (IF / IFS / AND / OR) | 2 |
| A5 | Clean customer names and phone numbers (TEXT functions) and build a full-name column | 2 |
| A6 | Bring Category, ProductName, UnitCost (from Products) and City, Format (from Stores) into transactions with VLOOKUP, XLOOKUP and INDEX-MATCH; add Cost and Margin | 3 |
| A7 | Detect UnitPrice keying errors and blanks by comparing with MRP; correct them. Recover blank DiscountPct (promotion lookup) and blank StoreID (same invoice) | 3 |
| A8 | Give each invoice a loyalty points band with an approximate-match lookup on Loyalty_Slabs | 3 |
| A9 | Pivot tables: sales by store × year; category × quarter; monthly trend; top 10 products; payment and channel mix; promo vs non-promo | 4 |
| A10 | Pivot charts for the trend, category and store views; group dates by month/quarter | 4 |
| A11 | Store vs target: actual and achievement % by store and year | 4–5 |
| A12 | One-page dashboard: KPI cards (Net sales, Margin %, Invoices, Avg bill, YoY growth), 4 charts, slicers for Year, City, Category and a timeline | 5 |
| A13 | Use an AI assistant to (a) suggest cleaning steps, (b) write two formulas, (c) summarise Customer_Feedback themes by store — then verify each output | 5 |
| A14 | Write 5 business insights with recommendations | 6 |

# 9. KPIs

| KPI | Definition |
|---|---|
| Net sales | Σ Quantity × UnitPrice × (1 − DiscountPct) |
| Gross margin % | (Net sales − Σ Quantity × UnitCost) ÷ Net sales |
| Invoices | Distinct InvoiceNo |
| Average bill value | Net sales ÷ Invoices |
| YoY growth % | Net sales 2025 ÷ Net sales 2024 − 1 |
| Target achievement % | Actual net sales ÷ RevenueTarget |
| Return rate % | Lines with Quantity < 0 ÷ total lines |
| Average rating | Mean of Rating by store |

# 10. Topic coverage matrix

| Syllabus topic | Covered by |
|---|---|
| Worksheet vs workbook, ribbon, formatting, shortcuts | A1 |
| Math functions (SUM/SUMIFS, ROUND, AVERAGEIFS, COUNTIFS) | A3, A11 |
| Text functions (TRIM, UPPER, PROPER, LEFT/RIGHT/MID, SUBSTITUTE, TEXT, CONCAT) | A2, A5 |
| Logical functions (IF, IFS, AND, OR, IFERROR) | A4, A7 |
| VLOOKUP (exact + approximate), XLOOKUP, INDEX-MATCH | A6, A7, A8 |
| Pivot creation, grouping, filtering, aggregations | A9, A10 |
| Dashboards: KPI visuals, slicers, layout, storytelling | A12, A14 |
| AI integration: cleaning, formula generation, summarisation | A13 |
| End-to-end project | A1–A14 |

# 11. Deliverables

Trainees keep their in-session work in their repo under `01-excel/guided/`:

- `UrbanBasket_Working.xlsx` — cleaned tables, formula columns, pivots, dashboard
- `README.md` — cleaning log (issue → fix → rows affected), KPI values, 5 insights
- `dashboard.png` — screenshot of the dashboard
