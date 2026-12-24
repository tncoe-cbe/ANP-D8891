# Day 12 pre-read — SQL interview essentials (25 min)

Today is the SQL mini-project day and ends with a mock round. Practise answering these **aloud** in under a minute each, and write the query for the coding ones on paper.

| # | Question | Key points |
|---|---|---|
| 1 | DELETE vs TRUNCATE vs DROP | rows with WHERE / all rows fast / whole table; DDL vs DML |
| 2 | WHERE vs HAVING | rows before grouping vs groups after |
| 3 | Order of execution | FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT |
| 4 | Types of joins | INNER, LEFT, RIGHT, (FULL via UNION), self-join, cross join |
| 5 | Primary vs foreign key; UNIQUE vs PK | uniqueness, NULLs, relationships |
| 6 | Normalisation 1NF–3NF | store each fact once; why; when to denormalise (reporting) |
| 7 | RANK vs DENSE_RANK vs ROW_NUMBER | ties and gaps |
| 8 | What is a view? An index? | saved query; faster lookups at the cost of slower writes |
| 9 | COUNT(*) vs COUNT(col) | NULLs |
| 10 | Subquery vs CTE vs JOIN | readability, reuse, performance usually similar |
| **Code** | Customers with no orders | LEFT JOIN … IS NULL / NOT EXISTS |
| **Code** | 2nd highest salary | DENSE_RANK = 2, or MAX below MAX |
| **Code** | Top 3 per group | ROW_NUMBER over PARTITION BY |
| **Code** | Duplicates in a table | GROUP BY all key columns HAVING COUNT(*) > 1 |
| **Code** | Month-on-month growth | CTE + LAG |

## Views — save a query as a virtual table
```sql
CREATE OR REPLACE VIEW vw_branch_kpis AS
SELECT b.branch_id, b.branch_name, b.city, SUM(a.current_balance) AS deposits
FROM branches b JOIN accounts a ON a.branch_id = b.branch_id
WHERE a.status <> 'Closed'
GROUP BY b.branch_id, b.branch_name, b.city;

SELECT * FROM vw_branch_kpis ORDER BY deposits DESC;
```
A view stores the **query**, not the data, so it always shows current results. Power BI (Module 4) can read views directly.

## Indexes — in one line
An index is like the index at the back of a book: it lets MySQL find rows without reading the whole table. Primary keys are indexed automatically.
