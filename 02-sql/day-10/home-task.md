# Day 10 home task — PayWave joins: merchants, banks, campaigns (BR-06 – BR-08)

**Due:** before Day 11 · **Time:** ~2 hrs · File: `02-sql/day-10/joins.sql`

1. **Merchant performance (BR-06):** per merchant — category, successful payments, GMV, refunds (LEFT JOIN refunds), refund value, refund rate %, MDR revenue. Show the top 10 by GMV.
2. **Q1 — suspicious merchant:** merchants with at least 30 successful payments ranked by refund rate. Then for the top merchant: refund rate by month (find when it started) and the most common refund reason.
3. **Duplicate postings (BRL-02):** self-join `transactions a JOIN transactions b` on same user, merchant and amount with `a.txn_id < b.txn_id` and `TIMESTAMPDIFF(SECOND, a.txn_time, b.txn_time) BETWEEN 0 AND 60`. Count them and the GMV they inflate.
4. **Refund checks:** refunds larger than the payment; refunds against payments that were not Success (join refunds → transactions).
5. **Users whose sign-up date is after their first transaction:** use a subquery or CTE with `MIN(txn_time)` per user.
6. **Q3 — campaign retention (BR-08):** for users who signed up by 31 Oct 2025, the % with a Success payment 31–60 days after sign-up, split by `signup_campaign` (NULL = organic). Use `EXISTS` with `DATEDIFF`. Also: cashback paid to FIRST100 users ÷ number of retained FIRST100 users = cost per retained user.
7. **Referrals:** self-join users to show referrer name next to the referred user; who referred the most people?
8. A **CTE** that builds a one-row-per-user summary (payments, GMV, failures, refunds, first and last payment date).

## Submit
`joins.sql` (commented) and `README.md` with answers to Q1, Q3 and duplicate postings as small tables + a recommendation for each. Update `daily-log.md`.

**Type group check:** the suspicious merchant and the campaign result should match within your type.
