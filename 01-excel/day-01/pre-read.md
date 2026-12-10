# Day 01 pre-read — Excel foundations (20 min)

Read before the session. The first Slido quiz covers this + Day 0 (GitHub).

## 1. Workbook vs worksheet
- **Workbook** = the whole `.xlsx` file. **Worksheet** = one tab inside it.
- Professional workbooks have one table per sheet, clear sheet names (`Sales_Transactions`, not `Sheet3`) and a README sheet explaining the data.

## 2. The ribbon you will use most
| Tab | What we use from it |
|---|---|
| Home | Number formats, conditional formatting, Format as Table, Find & Select |
| Insert | PivotTable, charts, slicers, timeline |
| Formulas | Name Manager, formula auditing (Trace Precedents) |
| Data | Remove Duplicates, Text to Columns, Data Validation, Get & Transform (Power Query) |
| View | Freeze Panes |

## 3. Excel Tables (Ctrl + T) — the habit that separates analysts from beginners
Select any cell in your data → **Ctrl + T** → *My table has headers* → name it (Table Design → Table Name, e.g. `tblSales`).

Why tables:
- Formulas fill down automatically and use readable names: `=[@Quantity]*[@UnitPrice]`
- New rows are included in pivots and formulas automatically
- Headers stay visible when you scroll; built-in filter buttons

## 4. Ten shortcuts to practise today
| Shortcut | Action |
|---|---|
| Ctrl + T | Create table |
| Ctrl + Arrow | Jump to the edge of data |
| Ctrl + Shift + Arrow | Select to the edge of data |
| Ctrl + Space / Shift + Space | Select column / row |
| Ctrl + 1 | Format cells |
| Ctrl + Shift + L | Toggle filters |
| Alt + = | AutoSum |
| Ctrl + ; | Today's date |
| F4 | Toggle $ (absolute reference) while editing a formula |
| Ctrl + Page Up/Down | Move between sheets |

Full list: https://exceljet.net/shortcuts

## 5. Dirty data — what to look for
Real exports are never clean. Before any analysis, check for: duplicate rows · extra spaces · inconsistent case (`UPI`, `upi`) · numbers stored as text (left-aligned, green triangle) · dates stored as text · impossible values (price 10× normal) · blanks that matter vs blanks that are valid.

## 6. Missing values — four possible decisions
Every blank needs a decision, and the decision must be written down.

| Decision | When | UrbanBasket example |
|---|---|---|
| **Keep blank (valid)** | The blank has a business meaning | CustomerID blank = walk-in; PromoCode blank = no promotion |
| **Recover** | The true value exists elsewhere | UnitPrice blank → MRP from Products; StoreID blank → another line of the same invoice |
| **Fill by rule** | A clear business rule or a neutral label | DiscountPct blank with no promo → 0; City blank → "Unknown" |
| **Exclude and report** | The value cannot be known and guessing would distort results | Quantity blank → exclude the line from sales, report how many |

Never fill a rating or a sales amount with 0 "to make it look complete" — 0 is a value, blank is "unknown".

How to find blanks fast: filter → (Blanks), or Home → Find & Select → Go To Special → Blanks, or `=COUNTBLANK(tblSales[Quantity])`.

## Try this (5 min)
Open `UrbanBasket_Raw_Data.xlsx`, go to `Sales_Transactions`, press Ctrl + Shift + L and open the **PaymentMode** filter. How many different spellings of "UPI" can you see?
