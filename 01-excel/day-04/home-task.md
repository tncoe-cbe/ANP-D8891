# Day 04 home task — pivots on GreenLeaf (BRD-B: B9, B10)

**Due:** before Day 5 · **Time:** ~90 min

Build each pivot on its own named sheet from your cleaned tables, and add a pivot chart where marked ★.

| Sheet | Build | What you must find |
|---|---|---|
| PV_SP_Qtr ★ | Salesperson × Year/Quarter, delivered sales | Who grew most from 2024 to 2025? |
| PV_Cat_Month ★ | Category × Month (grouped dates), delivered sales | **Leadership issue 3:** which category grows fastest in 2025? |
| PV_SKU_Month | SKU × Month, cases sold | **Leadership issue 1:** which SKU stops selling, and from which month? |
| PV_Returns | Salesperson × Year/Quarter: return value and return rate % (returned orders ÷ delivered orders) | **Leadership issue 2:** which salesperson and quarter, and what reasons dominate? |
| PV_TopRetailers ★ | Top 10 retailers by delivered sales, with Town and RetailerType | How dependent are you on the top 10 (% of sales)? |
| PV_Town | Town × RetailerType | Where should GreenLeaf add retailers? |

Use slicers for Year and Category on at least two pivots.

## Submit
Push to `01-excel/day-04/`: working file + README with each question's answer (one line + the number) and screenshots of 2 pivot charts. Update `daily-log.md`.

**Discuss with your type group** (same business, different numbers): did you all find the same SKU, salesperson-quarter and category? You should — if not, check your cleaning.

## Track tip
- **AI/ML:** the return-rate pivot is a first look at a target variable. What features might predict a return?
- **SQL/DB Dev:** write the `GROUP BY` query that would produce PV_SP_Qtr.
