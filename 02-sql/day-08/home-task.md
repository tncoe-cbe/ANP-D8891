# Day 08 home task — create, load and query PayWave (BR-01, BR-02)

**Due:** before Day 9 · **Time:** ~2 hrs · Use today's class examples as your model.

Your files: your region's PayWave BRD and `PayWave_<your ID>_data.sql` (ID in the trainer's sheet).

## 1. Create the tables — `02-sql/day-08/paywave_schema.sql`
- `CREATE DATABASE paywave;` `USE paywave;`
- One `CREATE TABLE` per table from the BRD data dictionary (section 11), **parents first**: merchants, campaigns, users, transactions, refunds.
- Use the column names **exactly** as in the dictionary — the data file inserts by column name.
- Add PRIMARY KEY, FOREIGN KEY, NOT NULL, DEFAULT and at least two CHECK constraints from the business rules.
- Run it until there are no errors.

## 2. Load your data
*File → Run SQL Script →* `PayWave_<ID>_data.sql`. If it fails, read the error (wrong column name? VARCHAR too short? a CHECK your data breaks?), fix your schema and reload. Still stuck after two tries? Post the error in the group — the trainer will share a reference schema.

Record the row count of each table in your README (`SELECT COUNT(*) FROM users;` …).

## 3. First queries — `02-sql/day-08/core_queries.sql` (10 queries, each with a comment)
- 4 with WHERE (`=`, `BETWEEN`, `IN`, `LIKE`, `IS NULL`)
- 2 with ORDER BY + LIMIT (e.g. 10 largest payments)
- 2 with DISTINCT (e.g. all categories, all bank partners)
- 1 with CASE WHEN (e.g. ticket-size band)
- 1 with a date function (e.g. payments in one month)

## Submit
`02-sql/day-08/`: `paywave_schema.sql`, `core_queries.sql`, `README.md` (row counts + 2 design decisions you made). Update `daily-log.md`.

## Track tip
- **SQL/DB Dev:** note which columns you would index and why.
- **SWE:** compare your tables with how you'd design Python classes for the same data.
