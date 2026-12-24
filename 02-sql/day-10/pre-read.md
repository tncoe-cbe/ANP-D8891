# Day 10 pre-read — Subqueries and CTEs (25 min)

Tomorrow is **JOINs** (combining tables — the SQL version of XLOOKUP). Tonight, two tools that make complex questions readable.

## 1. Subquery — a query inside a query
**In WHERE** — accounts with a balance above the bank's average:
```sql
SELECT account_id, current_balance FROM accounts
WHERE current_balance > (SELECT AVG(current_balance) FROM accounts);
```
**With IN** — customers who have a loan:
```sql
SELECT customer_id, first_name FROM customers
WHERE customer_id IN (SELECT customer_id FROM loans);
```
**With NOT EXISTS** — accounts with no transaction at all:
```sql
SELECT a.account_id FROM accounts a
WHERE NOT EXISTS (SELECT 1 FROM transactions t WHERE t.account_id = a.account_id);
```

## 2. CTE — a named, temporary result (`WITH`)
```sql
WITH branch_deposits AS (
    SELECT branch_id, SUM(current_balance) AS deposits
    FROM accounts WHERE status <> 'Closed'
    GROUP BY branch_id
)
SELECT * FROM branch_deposits WHERE deposits > 30000000;
```
Think of a CTE as a helper sheet in Excel: you build it once, give it a name, then use it below. CTEs make long queries readable and are used heavily in industry.

## 3. JOIN preview
| Join | Keeps | Excel comparison |
|---|---|---|
| `INNER JOIN` | Only rows that match in both tables | XLOOKUP, then filter out "Not found" |
| `LEFT JOIN` | All rows from the left table; NULLs where no match | XLOOKUP keeping every row |
| `RIGHT JOIN` | All rows from the right table | Rarely used — swap the tables and use LEFT |

```sql
SELECT a.account_id, a.account_type, b.branch_name, b.city
FROM accounts a
JOIN branches b ON b.branch_id = a.branch_id;
```

**Interview classic:** *"Find customers who have never taken a loan"* — be ready with two answers: `LEFT JOIN … WHERE l.loan_id IS NULL` and `NOT EXISTS`.
