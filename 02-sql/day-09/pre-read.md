# Day 09 pre-read — How SQL runs a query (20 min)

## 1. You write it in this order…
```sql
SELECT   branch_id, COUNT(*) AS accounts
FROM     accounts
WHERE    status <> 'Closed'
GROUP BY branch_id
HAVING   COUNT(*) > 150
ORDER BY accounts DESC
LIMIT    5;
```

## 2. …but the database runs it in this order
| Step | Clause | What happens |
|---|---|---|
| 1 | `FROM` (+ `JOIN`) | Pick the table(s) |
| 2 | `WHERE` | Throw away rows that don't match — **before grouping** |
| 3 | `GROUP BY` | Put the remaining rows into groups |
| 4 | `HAVING` | Throw away **groups** that don't match |
| 5 | `SELECT` | Calculate the output columns (aliases are created here) |
| 6 | `ORDER BY` | Sort (can use aliases) |
| 7 | `LIMIT` | Keep the first n rows |

## 3. Two classic consequences (interview favourites)
- **WHERE vs HAVING:** `WHERE` filters rows, `HAVING` filters groups. `WHERE COUNT(*) > 5` is an error — use `HAVING`.
- **Aliases:** you cannot use a SELECT alias in WHERE (`WHERE accounts > 150` fails) because WHERE runs before SELECT. ORDER BY can use it.

## 4. Aggregate functions
| Function | Excel twin | Notes |
|---|---|---|
| `COUNT(*)` | COUNTA of rows | counts rows |
| `COUNT(col)` | COUNTA of a column | **ignores NULLs** |
| `COUNT(DISTINCT col)` | Distinct count | |
| `SUM`, `AVG`, `MIN`, `MAX` | same | ignore NULLs |

Every column in SELECT must either be inside an aggregate or listed in GROUP BY.

## Try this (5 min)
Predict the result, then run it tomorrow: `SELECT COUNT(*), COUNT(email) FROM trustbank.customers;` — why are the two numbers different?
