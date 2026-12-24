# Day 09 home task — PayWave KPIs with aggregations (BR-05)

**Due:** before Day 10 · **Time:** ~90 min · File: `02-sql/day-09/kpis.sql`

Remember BRL-01: only **Success** transactions count for GMV, active users, cashback and MDR.

### Part A — data-quality audit (BR-03), file `02-sql/day-09/dq_audit.sql`
One query and count for each issue in BRD section 12: cashback on failed payments · NULL city and city spellings (`SELECT city, COUNT(*) … GROUP BY city`) · merchant category spellings · duplicate-posting candidates (`GROUP BY user_id, merchant_id, amount, DATE(txn_time) HAVING COUNT(*) > 1`). Write a CASE that maps every category variant to the 8 standard categories (BRL-06).

### Part B — KPIs (BR-05)

1. Status mix: count and % of Success, Failed, Pending.
2. GMV, number of successful payments and average ticket **by txn_type**.
3. **Monthly** GMV and monthly active users (`COUNT(DISTINCT user_id)`) for 2025.
4. GMV **by merchant category** using your CASE mapping from Day 8 inside GROUP BY.
5. Users by `kyc_level` and `device_os`; average age by device.
6. **Weekly failure rate by bank_partner** (`YEARWEEK(txn_time, 3)`): show the 5 worst bank-weeks with at least 25 attempts (HAVING). → this is your first look at **Q2**.
7. Cashback paid by `campaign_id`, with number of payments that got cashback.
8. Users who signed up each month, split by `signup_campaign` (NULL = organic).
9. One KPI of your own that the BRD doesn't ask for — explain why management would care.

## Submit
`dq_audit.sql` and `kpis.sql` with a comment above each query, and `README.md` with the results of 1, 2, 6 and 7 as tables plus three insights. Update `daily-log.md`.

**Type group check:** your numbers differ, but the worst bank-week in Q6 should be the **same bank and week** for everyone in your type. If not, check your filters.
