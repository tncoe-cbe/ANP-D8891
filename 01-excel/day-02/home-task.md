# Day 02 home task — functions on GreenLeaf (BRD-B: B3, B4, B5)

**File:** your `GreenLeaf_<roll>_Working.xlsx` · **Due:** before Day 3 · **Time:** ~90 min

## 1. Calculated columns in `tblOrders`
CasesStatus flag (blank Cases on a delivered order → "Excluded - missing cases") · OrderValue (Cases × PricePerCase × (1 − SchemeDiscountPct)), left empty for excluded orders · Year · Month (`yyyy-mm`) · Quarter · DeliveryDays (blank for cancelled orders — use IF) · LateDelivery flag (> 3 days) · OrderSize band: Small (< 3 cases), Medium (3–9), Bulk (10+) using **IFS**.

## 2. Summary sheet with SUMIFS / COUNTIFS / AVERAGEIFS
Only Delivered orders count as sales — add Status as a criterion in every formula.
1. Delivered sales by year (2024, 2025) and YoY growth %
2. Grid: Salesperson (rows) × Year (columns) — one formula copied across and down with mixed references
3. Number of orders and average order value by RetailerType
4. Cancelled orders count and cancellation rate %
5. Average delivery days and % late deliveries
6. Sales in your festival-season months vs the rest of the year — does the festival matter for your product line?

## 3. Text on `tblRetailers`
Clean Town (TRIM + PROPER) and create a `RetailerLabel` column like `R0045 – Lakshmi Stores (Madurai)`.

## Submit
Push to `01-excel/day-02/`: working file + `README.md` with your six answers in a table and two sentences on what they mean for the business. Update `daily-log.md`.

## Track tip
- **Data Analyst:** write each answer as a one-line insight, not just a number.
- **AI/ML:** note which of today's columns could be useful *features* for predicting late delivery.
- **SWE:** compare nested IF vs IFS for OrderSize — which is easier to maintain and why?
