# Day 08 pre-read — Data types, constraints and normalisation (25 min)

## 1. Choosing data types (MySQL)
| Type | Use for | Example |
|---|---|---|
| `INT`, `BIGINT` | Whole numbers, IDs, counts | `tenure_months INT` |
| `DECIMAL(p,s)` | **Money** — exact, never FLOAT | `amount DECIMAL(12,2)` → up to 9,999,999,999.99 |
| `VARCHAR(n)` | Text up to n characters | `city VARCHAR(40)` |
| `CHAR(n)` | Fixed-length codes | `ifsc_code CHAR(11)` |
| `DATE` / `DATETIME` | Dates / date + time | `'2025-03-14'`, `'2025-03-14 18:22:05'` |
| `BOOLEAN` | True/false (stored as 0/1) | `is_active BOOLEAN` |

Dates in SQL are always written **`'YYYY-MM-DD'`**.

## 2. Constraints — rules the database enforces
| Constraint | Meaning |
|---|---|
| `PRIMARY KEY` | Unique and not null; identifies each row |
| `FOREIGN KEY … REFERENCES` | Value must exist in the parent table |
| `NOT NULL` | Value required |
| `UNIQUE` | No duplicates (NULL allowed) |
| `DEFAULT` | Value used when none is given |
| `CHECK (condition)` | Row rejected if the condition is false, e.g. `CHECK (amount > 0)` |

## 3. Changing a table (DDL)
```sql
ALTER TABLE customers ADD COLUMN occupation VARCHAR(40);
ALTER TABLE customers MODIFY COLUMN occupation VARCHAR(60);
ALTER TABLE customers RENAME COLUMN occupation TO job_title;
ALTER TABLE customers DROP COLUMN job_title;
```
| Command | Removes | Structure kept? | Can use WHERE? |
|---|---|---|---|
| `DELETE FROM t WHERE …` | Selected rows | Yes | Yes |
| `TRUNCATE TABLE t` | All rows, fast | Yes | No |
| `DROP TABLE t` | The whole table | No | No |

## 4. Normalisation in one page
Goal: **store each fact once**.
- **1NF:** one value per cell (no "UPI, Card" in one cell), each row unique.
- **2NF:** every column depends on the *whole* key (no customer name sitting in a transactions table).
- **3NF:** no column depends on another non-key column (store `branch_id` in accounts, not branch city — city belongs in branches).

**Interview line:** *"Normalisation removes redundancy and update anomalies by splitting data into related tables linked by keys."*

## 5. Preview: reading data
```text
SELECT column1, column2 FROM table WHERE condition ORDER BY column LIMIT 10;
```
Operators: `=  <>  >  <  >=  <=  BETWEEN  IN (...)  LIKE 'UPI%'  IS NULL`.
