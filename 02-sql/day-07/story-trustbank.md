# The story behind the TrustBank data

Before writing a single query, understand **what happened in the real world** to create each row. Analysts who know the story write better queries and catch wrong results.

## Meet TrustBank
TrustBank is a South Indian bank founded in 1998 in Chennai. It has **12 branches** in Chennai, Coimbatore, Madurai, Bengaluru, Hyderabad, Kochi and Tiruchirappalli. Until 2024 every branch manager emailed a monthly Excel report to head office. The files never matched, crashed with big data, and nobody could answer a simple question like *"how many of our customers have a loan?"* across branches.

In mid-2024 the bank moved its data into a **MySQL database**. You are the analyst who has just been given access.

## One customer, five tables
Follow **Priya**, a software engineer in Bengaluru:

1. In 2019 she walks into **TrustBank Jayanagar** → one row in `branches` already exists for that branch.
2. She opens a relationship with the bank → **one row in `customers`** (her name, PAN, city, segment).
3. She opens a **Savings account**, and later an **FD** → **two rows in `accounts`**, both pointing to her `customer_id` and the branch's `branch_id`.
4. Every month her salary arrives by NEFT, she pays rent, buys groceries on UPI and withdraws cash at an ATM → **a new row in `transactions` for every single movement**, pointing to her account.
5. In 2023 she takes a **Personal loan** → **one row in `loans`** (principal, rate, EMI, outstanding, overdue days).
6. She has a debit card and a credit card → **two rows in `cards`**.

So one person creates rows in **six tables** — linked by keys.

```mermaid
erDiagram
    BRANCHES ||--o{ ACCOUNTS : "holds"
    BRANCHES ||--o{ LOANS : "books"
    CUSTOMERS ||--o{ ACCOUNTS : "owns"
    CUSTOMERS ||--o{ LOANS : "borrows"
    CUSTOMERS ||--o{ CARDS : "has"
    ACCOUNTS ||--o{ TRANSACTIONS : "records"
    ACCOUNTS |o--o{ CARDS : "debit card linked to"
```

Read `||--o{` as **"one … to many"**: one customer can have many accounts; each account belongs to exactly one customer.

## Why not one big sheet?
If we stored everything in one Excel sheet, Priya's name, PAN and city would be repeated on **every transaction row** — hundreds of times. If she moves city, hundreds of cells must change, and some will be missed. Splitting data into tables where each fact is stored **once** is called **normalisation**. Keys let us join the tables back together whenever we need to.

## What can go wrong in real data (and is in your data)
Real systems are messy. While moving from the old core-banking system:
- transactions before July 2024 kept **old channel codes** (`UPI-P2M`, `POS`, `ATM-WDL`…)
- some branches typed cities as `Bangalore`, `Madras`, `Cochin`, `Trichy`
- a few customers were created **twice** with the same PAN
- some long-overdue loans were never re-tagged as **NPA**
- a few transactions have **zero/negative amounts** or **dates after the extract** (a server clock issue)

Part of your job is to **find these with SQL** — not to delete them blindly.

## What leadership wants to know
| Who | Question |
|---|---|
| CFO | How much money do we hold, and what share is low-cost CASA (Savings + Current)? |
| Chief Risk Officer | Which branch has the worst loan quality (NPA)? Which bad loans are mis-tagged? |
| Head – Retail | How many accounts have gone silent (dormant)? |
| CEO | Are customers moving to UPI? Which branches lead? |

By Day 12 you will answer all of these with SQL you wrote yourself.

## Your home dataset — PayWave
At home you work on **PayWave**, a digital wallet (like the payment apps on your phone). Read your BRD tonight — your project type tells you which city region you analyse. Ask the same questions: *who creates each row, which tables are linked, and what can go wrong?*
