# Day 11 pre-read — Window functions: Top-N per group and "Nth highest" (25 min)

## 1. The problem GROUP BY can't solve
`GROUP BY` collapses rows. But what if you want to **keep every row** and add a rank, a running total or the previous month's value next to it? That is a **window function**.

```sql
SELECT branch_id, account_id, current_balance,
       RANK() OVER (PARTITION BY branch_id ORDER BY current_balance DESC) AS rank_in_branch
FROM accounts;
```
- `OVER (...)` turns a function into a window function.
- `PARTITION BY` = "restart for each group" (like a group in a pivot, without collapsing).
- `ORDER BY` inside OVER = the order used for ranking or running totals.

## 2. Ranking: ROW_NUMBER vs RANK vs DENSE_RANK
Balances 900, 800, 800, 700:

| Value | ROW_NUMBER | RANK | DENSE_RANK |
|---|---|---|---|
| 900 | 1 | 1 | 1 |
| 800 | 2 | 2 | 2 |
| 800 | 3 | 2 | 2 |
| 700 | 4 | **4** | **3** |

## 3. Top-N per group (very common interview question)
Top 3 accounts by balance in **each** branch:
```sql
SELECT * FROM (
  SELECT branch_id, account_id, current_balance,
         ROW_NUMBER() OVER (PARTITION BY branch_id ORDER BY current_balance DESC) AS rn
  FROM accounts
) x
WHERE rn <= 3;
```
You can't filter on `rn` in the same query's WHERE (window functions are calculated after WHERE) — so wrap it in a subquery or CTE.

## 4. Nth highest value
Second-highest loan principal:
```sql
SELECT principal FROM (
  SELECT principal, DENSE_RANK() OVER (ORDER BY principal DESC) AS dr FROM loans
) x WHERE dr = 2 LIMIT 1;
```
(Older approach: `SELECT MAX(principal) FROM loans WHERE principal < (SELECT MAX(principal) FROM loans);`)

## 5. LAG and LEAD — previous and next row
```text
LAG(value)  OVER (ORDER BY month)   -- last month's value
LEAD(value) OVER (ORDER BY month)   -- next month's value
SUM(value)  OVER (ORDER BY month)   -- running total
```
