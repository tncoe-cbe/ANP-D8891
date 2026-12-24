# Day 08 home task — load and audit PayWave (BR-02, BR-03, BR-04)

**Due:** before Day 9 · **Time:** ~90 min

1. Run your `paywave_schema.sql`, then **File → Run SQL Script → `PayWave_<ID>_data.sql`**. If it fails, read the error: wrong column name, too-short VARCHAR, a CHECK your data breaks? Fix your schema and reload. (Reference schema will be shared after this task if you are stuck.)
2. **Row counts** for all 5 tables — record them in your README.
3. **15 core queries** (`02-sql/day-08/core_queries.sql`), each with a comment saying what it answers:
   - 5 using WHERE with `=`, `BETWEEN`, `IN`, `LIKE`, `IS NULL`
   - 3 using ORDER BY + LIMIT (e.g. 10 largest payments)
   - 3 using DISTINCT
   - 2 using CASE WHEN (e.g. ticket size band; age group from date_of_birth)
   - 2 using date functions (month, weekday, days between)
4. **Data-quality audit (BR-03)** in `02-sql/day-08/dq_audit.sql` — one query per issue in BRD section 12, with the count:
   - duplicate postings (hint: you will need a self-join on Day 10 — today, try `GROUP BY user_id, merchant_id, amount, DATE(txn_time) HAVING COUNT(*) > 1` as a first look)
   - cashback on failed payments · refunds larger than the payment (needs a join — try it!) · NULL city and city spellings · merchant category spellings
5. Write a CASE expression that maps every category variant to the 8 standard categories (BRL-06).

## Submit
`02-sql/day-08/`: `core_queries.sql`, `dq_audit.sql`, `README.md` with counts and a data-quality table (issue · query · count). Update `daily-log.md`.

## Track tip
- **SQL/DB Dev:** add the CHECK constraints that would have blocked each issue — which ones can't be enforced by a simple CHECK, and why?
- **AI/ML:** note which issues would silently distort a machine-learning model if not fixed.
