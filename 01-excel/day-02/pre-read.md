# Day 02 pre-read — References and named ranges (20 min)

## 1. Relative, absolute and mixed references
When you copy a formula, Excel shifts the cell references. The `$` sign locks them.

| Reference | Copied down one row | Copied right one column | Use when |
|---|---|---|---|
| `A1` (relative) | `A2` | `B1` | Normal row-by-row calculations |
| `$A$1` (absolute) | `$A$1` | `$A$1` | A fixed rate, e.g. GST % in one cell |
| `$A1` (mixed) | `$A2` | `$A1` | Column fixed, row moves |
| `A$1` (mixed) | `A$1` | `B$1` | Row fixed, column moves (e.g. header month) |

Press **F4** while the cursor is on a reference to cycle through the four types.

**Example:** GST rate 18% in `H1`. In row 2: `=F2*$H$1`. Copy down — every row still uses `H1`.

Inside Excel Tables you rarely need `$`: `=[@Quantity]*[@UnitPrice]` always points to the same row, and `tblSales[NetValue]` always means the whole column.

## 2. Named ranges
Formulas → Name Manager → New → name `GST_Rate`, refers to `=Sheet1!$H$1`. Now `=F2*GST_Rate` — readable and safe to copy.

## 3. Functions you will use tomorrow (skim)
| Group | Functions |
|---|---|
| Math | SUM, SUMIFS, COUNTIFS, AVERAGEIFS, ROUND, ABS, MAX/MIN |
| Text | TRIM, UPPER, LOWER, PROPER, LEFT, RIGHT, MID, LEN, FIND, SUBSTITUTE, TEXT, CONCAT / `&` |
| Logical | IF, IFS, AND, OR, NOT, IFERROR |
| Date | YEAR, MONTH, DAY, WEEKDAY, EOMONTH, TODAY, DATEDIF |

Reference pages: https://exceljet.net/functions/sumifs-function · https://exceljet.net/functions/if-function

## Try this (5 min)
In a blank sheet: put 100, 200, 300 in A1:A3 and 10% in C1. In B1 write `=A1*C1` and copy down. Why are B2 and B3 zero? Fix it with F4.
