# Day 11 home task — PayWave window functions (BR-09)

**Due:** before Day 12 · **Time:** ~90 min · File: `02-sql/day-11/windows.sql`

1. **Top 3 merchants by GMV in each category** (DENSE_RANK, using your cleaned category).
2. **Month-on-month GMV growth** with LAG — absolute and %.
3. **Running GMV** through 2025 (`SUM(...) OVER (ORDER BY month)`).
4. **Monthly active users** and their MoM change with LAG; which month dropped the most?
5. **Each user's first and latest payment** using ROW_NUMBER (= 1 pattern) — then the share of users whose latest payment is more than 60 days before 31 Dec 2025 (churn risk).
6. **Rank partner banks** by success rate for each month (RANK with PARTITION BY month). Which bank is last most often?
7. **Nth highest:** the 3rd-highest single payment, and the 2nd-highest-GMV merchant in each category.
8. **Days between consecutive payments** per user (LAG on txn_time) → average gap for engaged vs FIRST100 users.

## Submit
`windows.sql` (commented) and `README.md` with results of 1, 2 and 6 and two insights. Update `daily-log.md`.

## Track tip
- **AI/ML:** results of 5 and 8 are strong features for a churn model — save them as a table `user_features`.
- **SQL/DB Dev:** run `EXPLAIN` on query 1 and note whether an index on `transactions(merchant_id, status)` would help.
