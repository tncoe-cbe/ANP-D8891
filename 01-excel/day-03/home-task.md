# Day 03 home task — lookups on GreenLeaf (BRD-B: B6, B7, B8)

**Due:** before Day 4 · **Time:** ~2 hrs (the most important task this week)

## 1. Enrich `tblOrders`
Bring in with **XLOOKUP**: Category, Brand, CostPerCase (from SKUs) · Town, RetailerType (from Retailers).
Bring in with **INDEX-MATCH**: Salesperson Name. Do at least one column with **VLOOKUP** too and write one line on why it is weaker.

## 2. Close yesterday's open issues
- **Price errors and blank prices:** compare PricePerCase with the SKU master price; fix both the 10× errors and the blanks from the master; log how many of each.
- **Missing SalespersonID:** decide a rule (e.g. the salesperson who most often serves that retailer) or mark them `Unassigned`. Explain your rule in the README — there is no single correct answer, but there must be a reason.
- Recalculate OrderValue and add GrossMargin = OrderValue − Cases × CostPerCase.

## 3. Value the returns (`tblReturns`)
For each return, look up the order's PricePerCase, SchemeDiscountPct, SalespersonID and OrderDate from `tblOrders` (key: OrderID), then ReturnValue = CasesReturned × price × (1 − discount).

## 4. Incentives (approximate match)
Sheet `Incentives`: one row per Salesperson × Month.
- Actual = SUMIFS of delivered OrderValue
- Target = lookup from `tblTargets` (two criteria: SalespersonID + Month)
- Achievement % = Actual ÷ Target
- IncentivePct = approximate-match lookup on `tblSlabs` · Incentive ₹ = Actual × IncentivePct
- Total incentive payout for 2025 = ?

## Submit
Push to `01-excel/day-03/`: working file + README with: issues closed, your missing-salesperson rule, total return value, top 3 salespersons by 2025 incentive. Update `daily-log.md`.

## Track tip
- **SQL/DB Dev:** every lookup you wrote is a JOIN. Write the matching `JOIN … ON …` line next to each in your README.
- **SWE:** write the incentive logic as pseudo-code (inputs → steps → output).
