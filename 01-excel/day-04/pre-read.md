# Day 04 pre-read — Power Query in Excel (awareness, 20 min)

Everything we cleaned by hand on Day 1 has to be redone every month when a new export arrives. **Power Query** records your cleaning steps once and replays them with one click (Data → Refresh).

## Where to find it
Data → Get & Transform Data → **From Table/Range** (or From Workbook / From Folder).

## What the editor does
| Manual step we did | Power Query equivalent |
|---|---|
| TRIM / UPPER on ProductCode | Transform → Format → Trim / UPPERCASE |
| Replace `UBP` with `UB-P` | Transform → Replace Values |
| Convert text quantities | Change Type → Whole Number |
| Fix text dates | Change Type → Using Locale → Date, English (India) |
| Remove duplicates | Home → Remove Rows → Remove Duplicates |
| XLOOKUP Category from Products | Home → **Merge Queries** (like a SQL join) |
| Stack Jan + Feb files | Home → **Append Queries** |

Every step appears under **Applied Steps** on the right — delete or reorder them like an undo history. Close & Load sends the clean result back to a sheet or straight to a pivot.

Why it matters for you: Power BI (Module 4) uses the same Power Query editor. Learning it now saves time later and is a common interview question: *"How would you automate a monthly cleaning process in Excel?"*

## Pivot tables — what we build tomorrow
A pivot table summarises thousands of rows by dragging fields into four areas:

| Area | Holds | Example |
|---|---|---|
| Rows | Categories down the side | StoreID |
| Columns | Categories across the top | Year |
| Values | Numbers to aggregate | Sum of NetValue |
| Filters | Whole-report filter | Category |

## Try this (5 min)
Select a cell in `tblProducts` → Data → From Table/Range. Look at the editor, apply Trim to ProductName, then Close & Load To → new sheet. You have just built your first query.
