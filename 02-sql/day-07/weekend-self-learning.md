# Weekend self-learning (3 days) — get comfortable before Day 8

Spend about **1.5 hours a day**. Each day ends with a small push to your GitHub repo in `02-sql/day-07/`. Stuck on anything — post it in the group, even a small doubt.

---

## Day 1 — Understand the words (concepts)
1. Read [`foundations.md`](foundations.md) fully: bank basics and the database world.
2. Read [`story-trustbank.md`](story-trustbank.md): follow Priya through six tables.
3. In `02-sql/day-07/README.md`, write **in your own words** (2–3 lines each, no copying):
   - SQL vs MySQL vs RDBMS vs MySQL Workbench
   - Client vs server — use your own analogy (not the restaurant one)
   - Primary key vs foreign key, with one TrustBank example
   - Savings vs Current vs FD; what NPA means; what CASA means
4. Push: `day-07: concepts in my own words`

## Day 2 — Install and explore (hands-on, no writing of complex SQL yet)
1. Install MySQL Server + Workbench on your own laptop with [`mysql-setup-guide.md`](mysql-setup-guide.md). (Lab PCs are ready, but you need it at home too.)
2. Load TrustBank: *File → Run SQL Script* → `datasets/brd-a/trustbank_01_schema.sql`, then `trustbank_02_data.sql`.
3. Run these one at a time and **look** at the results:
```sql
SHOW DATABASES;
USE trustbank;
SHOW TABLES;
DESCRIBE customers;
DESCRIBE transactions;
SELECT * FROM branches;
SELECT * FROM customers LIMIT 10;
SELECT * FROM accounts LIMIT 10;
SELECT * FROM transactions LIMIT 20;
SELECT * FROM loans LIMIT 10;
SELECT COUNT(*) FROM transactions;
```
4. Answer by **looking** at the results (write answers in your README):
   - How many branches are there, and in which cities?
   - Pick one customer from `customers LIMIT 10`. Using their `customer_id`, find their accounts by scrolling `SELECT * FROM accounts LIMIT 50;` — what types do they have?
   - What values do you see in the `channel` column of transactions? Any strange ones?
   - Which columns in `transactions` are dates, which are numbers, which are text? (Use `DESCRIBE`.)
   - Find one loan row and explain each column in plain words (principal, EMI, outstanding, overdue days, status).
5. Take a screenshot of Workbench showing the result of `SELECT * FROM branches;` and add it to your README.
6. Push: `day-07: mysql installed and trustbank explored`

## Day 3 — Meet your own company: PayWave
1. Find your dataset ID and type in the trainer's sheet. Open your **PayWave BRD** (`brd/paywave-by-type/`).
2. Read sections 1, 2, 3 and 7 (summary, background, problem, key questions) and the glossary.
3. Payment-app words you need:

| Term | Meaning |
|---|---|
| **Wallet / payment app** | App that lets you pay by scanning a QR code or entering a number |
| **P2M** | Person-to-merchant payment (paying a shop) |
| **P2P** | Person-to-person (sending money to a friend) |
| **Merchant** | A shop or business that accepts payments |
| **GMV** | Gross Merchandise Value — total value of successful payments |
| **MDR** | Merchant Discount Rate — small % fee the merchant pays per payment; how PayWave earns |
| **Cashback** | Money given back to the user as a reward (campaign) |
| **Refund** | Money returned to the user after a payment (cancelled or not received) |
| **Partner bank** | The bank that actually moves the money behind each payment |
| **Success / Failed / Pending** | Result of a payment attempt |
| **Retention** | Share of users who keep using the app after joining |

4. Write the **PayWave story** in your README in 5–6 lines, like the TrustBank story: *a user downloads the app → which table gets a row? They pay a shop → which tables? They ask for a refund → which table?*
5. Look at section 11 (data dictionary). Draw a simple **diagram of the 5 tables** with arrows showing which column links to which (paper photo is fine).
6. Push: `day-07: paywave story and table diagram`

---

## What Day 8 looks like
We start with a Slido on these concepts, then create tables ourselves (CREATE, constraints, data types), load data, and write our first real queries. If you finished all three days above, you will be ahead.
