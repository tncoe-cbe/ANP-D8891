---
title: "GreenLeaf FMCG Distributors — Business Requirements Document (BRD-B)"
subtitle: "Module 1: Advanced Excel Essentials | Retail & FMCG | Individual practice at home + module project"
---

# 1. Document purpose

This BRD is for **independent home practice**. Every evening (Days 1–5) you complete the part of this BRD that matches the day's topic, and on Day 6 you submit the full project. You apply on your own what you practised on UrbanBasket in the session.

**Your dataset is personal.** Each trainee has a file named `GreenLeaf_<your roll no>.xlsx`. You share a business type with 4 other trainees — discuss approaches with them — but your numbers, data problems and answers are your own. Copied answers will not match your data.

# 2. Business background

GreenLeaf is a regional **FMCG distributor**. It buys products in cases from brands and supplies them to retailers — kirana stores, supermarkets, medical stores, wholesalers and hotels — across one state. A field team of 8–12 salespersons takes orders. Each salesperson has a monthly sales target and earns an incentive based on achievement.

There are six GreenLeaf businesses. Your type is in the README sheet of your file.

| Type | Product line | Territory | Peak season |
|---|---|---|---|
| 1 | Snacks & Beverages | Tamil Nadu | Pongal (Jan), Diwali |
| 2 | Personal Care | Karnataka | Ugadi (Mar/Apr), Diwali |
| 3 | Home Care | Kerala | Onam (Aug/Sep), Christmas |
| 4 | Dairy & Bakery | Telangana | Ugadi, Dasara/Diwali |
| 5 | Staples & Foods | Andhra Pradesh | Sankranti (Jan), Diwali |
| 6 | Baby & Health Care | Maharashtra | Ganesh Chaturthi (Sep), Diwali |

# 3. Business problem

The owner receives order exports from the field app, a returns register from the warehouse and target sheets from the sales manager — all in different shapes and with typing mistakes. Leadership has noticed three things they cannot explain:

1. **One product stopped selling** partway through 2025.
2. **Returns jumped sharply** for one salesperson in one quarter.
3. **One category is growing much faster** than the others in 2025.

They want a clean, trusted analysis, a salesperson incentive calculation and a one-page dashboard that explains these three issues and overall performance.

# 4. Data scope

| Sheet | Key columns | Notes |
|---|---|---|
| Orders | OrderID, OrderDate, RetailerID, SKU, Cases, PricePerCase, SchemeDiscountPct, SalespersonID, DeliveryDate, Status | 3,800–5,600 rows. Only **Delivered** orders count as sales |
| Retailers | RetailerID, RetailerName, Town, RetailerType, CreditDays, OnboardDate | 150–240 retailers |
| SKUs | SKU, Description, Category, Brand, UnitsPerCase, CostPerCase, PricePerCase | 12–18 products |
| Salespersons | SalespersonID, Name, Territory, JoinDate | 8–12 people |
| Returns | ReturnID, OrderID, SKU, CasesReturned, Reason, ReturnDate | Value returns using the order's price and discount |
| Sales_Targets | SalespersonID, Month (yyyy-mm), SalesTarget | Monthly |
| Incentive_Slabs | AchievementFrom, IncentivePct | Approximate-match lookup |
| Retailer_Feedback | FeedbackID, RetailerID, FeedbackDate, Rating, Comment | Free text for AI summarisation |

**Business rules**

- Order value = Cases × PricePerCase × (1 − SchemeDiscountPct)
- Return value = CasesReturned × the order's PricePerCase × (1 − the order's SchemeDiscountPct)
- Net sales after returns = Delivered order value − Return value
- Delivery days = DeliveryDate − OrderDate
- Blank SchemeDiscountPct = no scheme = 0
- Blank or wrong PricePerCase → use the SKU master price
- A delivered order with blank Cases cannot be valued — exclude it from sales KPIs and report the count
- Blank DeliveryDate on a Cancelled order is valid
- Retailers with no Town → "Unknown"; standardise old town names (e.g. Bangalore → Bengaluru, Trivandrum → Thiruvananthapuram)
- Returns with no Reason → "Not recorded"; Feedback with no Rating stays blank (never 0)
- Achievement % = Actual delivered sales ÷ SalesTarget; Incentive = Actual × IncentivePct from the slab

# 5. Requirements by day (home tasks)

| Day | Requirement |
|---|---|
| 1 | **B1** Convert all sheets to Tables, format and freeze headers. **B2** Find every data-quality issue (duplicates, codes, status text, text numbers, text dates, price errors, town spellings) and **profile every blank** (Cases, PricePerCase, SchemeDiscountPct, SalespersonID, DeliveryDate, Town, Reason, Rating): classify each as *valid / recover / fill by rule / exclude*. Log it: *issue → how found → fix → rows affected* |
| 2 | **B3** Add OrderValue, Year, Month, Quarter, DeliveryDays columns. **B4** Flags with IF/IFS: Delivered vs Cancelled, late delivery (> 3 days), order size band (Small/Medium/Bulk). **B5** Total sales by year, town and retailer type with SUMIFS/COUNTIFS/AVERAGEIFS |
| 3 | **B6** Bring Category, CostPerCase (SKUs), Town, RetailerType (Retailers) and Salesperson Name into Orders with XLOOKUP **and** INDEX-MATCH (both). **B7** Value the Returns sheet with lookups to Orders. **B8** Monthly incentive per salesperson using an approximate-match lookup on Incentive_Slabs |
| 4 | **B9** Pivots: sales by salesperson × quarter, category × month, top 10 retailers, returns rate by salesperson × quarter, SKU × month (to find the product that stopped selling). **B10** Pivot charts with date grouping |
| 5 | **B11** One-page dashboard: KPI cards (Net sales after returns, YoY growth, Return rate, Avg delivery days, Target achievement), 4+ charts, slicers + timeline. **B12** Use AI to summarise Retailer_Feedback themes and to draft one complex formula — record the prompt, the output and how you checked it |
| 6 | **B13** Final submission: explain the three leadership issues with evidence, 5 insights with recommendations, and your track extension |

# 6. KPIs

Net sales (delivered) · Return value and return rate % · Net sales after returns · Gross margin % · YoY growth % · Average delivery days · Target achievement % · Incentive payout · Average retailer rating

# 7. Track extension (Day 6, pick your track)

| Track | Extension |
|---|---|
| Data Analyst | Add a "What-if" sheet: Goal Seek / scenario for the scheme discount needed to hit next year's target; write a one-page executive summary |
| AI/ML Engineer | Build an ML-ready sheet with **one row per retailer**: recency, frequency, monetary value, return rate, average delivery days, preferred category. Add a data dictionary |
| SQL / Database Developer | Design a normalised table structure (tables, primary/foreign keys, data types) for this data. Export each clean table as CSV with consistent keys — you will load these in Module 2 |
| Software / Backend Developer | Create 3 reusable named LAMBDA functions (e.g. `ORDERVALUE`, `RETURNRATE`, `INCENTIVE`) and document each like an API: inputs, output, example, edge cases |

# 8. Topic coverage matrix

| Syllabus topic | Covered by |
|---|---|
| Workbook management, formatting, shortcuts | B1, B2 |
| Math, text, logical functions | B2–B5 |
| VLOOKUP / XLOOKUP / INDEX-MATCH (exact and approximate) | B6–B8 |
| Pivot tables and charts, grouping, filtering | B9, B10 |
| Dashboards, KPIs, slicers, storytelling | B11, B13 |
| AI integration | B12 |
| End-to-end project | B1–B13 |

# 9. Submission

Push to your repo under `01-excel/project/`:

- `GreenLeaf_<roll>_Solution.xlsx`
- `README.md` with: data-quality log, KPI table, the three leadership issues explained, 5 insights, AI usage log, track extension notes
- `dashboard.png`

**Evaluation (100):** Requirements covered 30 · Technical correctness 30 · Insights and recommendations 20 · GitHub hygiene (structure, README, daily commits) 10 · Walkthrough 10
