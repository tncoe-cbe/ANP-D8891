# Day 01 home task — clean your GreenLeaf data (BRD-B: B1, B2)

**File:** `GreenLeaf_<your roll no>.xlsx` · **Due:** before the Day 2 session · **Time:** ~90 min

1. Save a copy as `GreenLeaf_<roll>_Working.xlsx`. Never edit the original.
2. Read the README sheet. Note your project type, product line, state and festival season.
3. Convert every sheet to a named Table (`tblOrders`, `tblRetailers`, `tblSKUs`, `tblSalespersons`, `tblReturns`, `tblTargets`, `tblSlabs`, `tblFeedback`). Freeze headers, apply ₹, % and date formats.
4. Create an **Issue_Log** sheet: Issue · Sheet/Column · How I found it · Fix (formula or tool) · Rows affected.
5. Find and fix **every** data-quality issue in `Orders` and `Retailers`. There are at least 7 kinds. Hints: look at SKU codes, Status, Cases, OrderDate, PricePerCase, SalespersonID, Town, and duplicate rows.
   - Price errors and missing salesperson IDs: **log them today**, fix them on Day 3 with lookups.
6. **Blank profile:** count blanks in every column (`COUNTBLANK`) and classify each column's blanks as *valid / recover / fill by rule / exclude*. Today, fix: Town (standardise old names like Bangalore, Trivandrum, Vizag; blanks → "Unknown"), Returns Reason (blank → "Not recorded"), SchemeDiscountPct (blank → 0, business rule). Log PricePerCase and Cases blanks as open — they are handled on Days 2–3.
7. Do not delete Cancelled orders or rows with a blank DeliveryDate — explain in your log why they are valid. Do not put 0 in blank feedback ratings.

## Submit
Push to `01-excel/day-01/` in your repo:
- `GreenLeaf_<roll>_Working.xlsx`
- `README.md`: your issue log as a markdown table + row count before and after cleaning + one thing you learned
- Update `daily-log.md`

## Track tip
- **SQL/DB Dev:** in your README, write which column of each sheet should be the primary key and why.
- **SWE:** note one rule from your cleaning that you could turn into a reusable function later.

## Self-check
Your cleaned Status column should contain only `Delivered` and `Cancelled`. Every SKU should look like `GL-007`.
