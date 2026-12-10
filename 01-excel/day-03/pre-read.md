# Day 03 pre-read — Conditional formatting & data validation (20 min)

## 1. Conditional formatting (Home → Conditional Formatting)
Makes patterns visible without charts.

| Rule | Example use |
|---|---|
| Highlight Cells Rules → Duplicate Values | Spot duplicate invoice lines |
| Top/Bottom Rules → Top 10 | Best-selling products |
| Data Bars | Compare sales across stores inside the table |
| Color Scales | Heat map of month × category |
| Icon Sets | ▲▼ for target achievement |
| **Use a formula** | `=$K2<0` highlights the whole row of a return |

Tip: when using a formula rule on a range starting at row 2, write the formula for row 2 and lock only the column (`$K2`).

## 2. Data validation (Data → Data Validation)
Stops bad data from being typed in the first place.
- **List:** a dropdown of allowed values, e.g. `UPI,Cash,Card,Wallet` or a range like `=tblStores[StoreID]`
- **Whole number / Decimal:** e.g. Quantity between −10 and 100
- **Date:** within 2024–2025
- **Input message** and **error alert** explain the rule to the user

Interview angle: *"How would you prevent the PaymentMode problem from happening again?"* → a dropdown with data validation at the point of entry.

## 3. Lookups preview — what we solve tomorrow
`tblSales` has ProductCode but not Category or UnitCost. Those live in `tblProducts`. A **lookup** fetches a value from another table using a matching key — like a join in SQL.

`=XLOOKUP(what to find, where to look, what to return, "if not found")`

Read: https://exceljet.net/functions/xlookup-function and https://exceljet.net/articles/index-and-match

## Try this (5 min)
On your cleaned `tblSales`, add a formula rule that colours every return row (negative quantity) light red.
