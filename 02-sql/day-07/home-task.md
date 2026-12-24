# Day 07 home task — design the PayWave database (BRD-B: BR-01)

**Due:** before Day 8 · **Time:** ~90 min

Your files: `02-sql/brd/<your type's PayWave BRD>` and `02-sql/datasets/brd-b/PayWave_<your ID>_data.sql` (find your ID and type in the trainer's sheet).

1. **Finish setup:** MySQL Server + Workbench working; TrustBank loaded (`SELECT COUNT(*) FROM trustbank.transactions;` → 47402).
2. **Read your PayWave BRD** sections 2, 7, 10 and 11. In your README, write the PayWave story in 5–6 lines like the TrustBank story: *who creates a row in each table, and when?*
3. **Draw the ER diagram** (paper photo, draw.io, or a Mermaid block in your README): 5 tables, primary keys, foreign keys, one-to-many lines.
4. **Write the CREATE TABLE statements** for all 5 tables in `02-sql/day-07/paywave_schema.sql`:
   - `CREATE DATABASE paywave;` then one `CREATE TABLE` per table, in an order that works with foreign keys (parents first).
   - Use the column names **exactly** as in the data dictionary — the data file inserts by column name.
   - Choose data types (VARCHAR length, DECIMAL precision, DATE vs DATETIME).
   - Add PRIMARY KEY, FOREIGN KEY, NOT NULL, DEFAULT and at least two CHECK constraints from the business rules.
5. **Run your script.** Fix every error until it runs cleanly. Do **not** load the data yet — that is tomorrow.

## Submit
`02-sql/day-07/`: `paywave_schema.sql`, ER diagram, `README.md` (story + 3 design decisions you made and why). Update `daily-log.md`.

## Track tip
- **SQL/DB Dev:** explain which columns you would index and why (we'll test it on Day 12).
- **SWE:** compare your schema with how you'd design Python classes for the same data.
