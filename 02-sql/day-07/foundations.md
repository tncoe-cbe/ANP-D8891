# Day 07 — Foundations: bank basics + the database world explained

Read this slowly. No SQL knowledge is needed. By the end you should be able to explain, in your own words, every term in **bold**.

---

## Part A — Bank basics (you need these to understand the TrustBank data)

### A1. The bank's simple business model
A bank **takes money from people who want to keep it safe** (deposits) and **lends money to people who need it** (loans). It pays a small interest on deposits and charges a higher interest on loans. The difference is how the bank earns.

```
  Depositors ──money──► BANK ──loans──► Borrowers
             ◄─small interest─  ◄─higher interest─
```

### A2. Where people keep money — account types
| Term | Meaning | Everyday example |
|---|---|---|
| **Savings account** | Personal account for salary, daily spending; earns small interest | Priya's salary account |
| **Current account** | Business account with many transactions; usually no interest | A shop owner's account |
| **Fixed Deposit (FD)** | Money locked for a fixed period at a higher interest rate | ₹1 lakh locked for 1 year |
| **Balance** | Money in the account right now | ₹84,520 |
| **Deposits** | Total money customers keep with the bank | All balances added together |
| **CASA** | **C**urrent **A**ccount + **S**avings **A**ccount money. Cheap money for the bank because it pays little or no interest on it | A bank wants a high **CASA ratio** |

### A3. How money moves — transactions
| Term | Meaning |
|---|---|
| **Transaction** | Any movement of money in or out of an account |
| **Credit** | Money coming **into** the account (salary, refund, money received) |
| **Debit** | Money going **out** (shopping, rent, ATM withdrawal) |
| **Channel** | *How* the money moved |
| **UPI** | Instant payment from the phone (GPay, PhonePe-style apps) |
| **NEFT** | Bank-to-bank transfer, used for salaries and rent |
| **RTGS** | For large amounts (₹2 lakh and above), settled in real time |
| **IMPS** | Instant transfer between banks, any time |
| **ATM** | Cash withdrawal from a machine |
| **Card / POS** | Paying by debit or credit card at a shop machine (Point of Sale) |
| **Branch** | Done at the bank counter |

### A4. Loans
| Term | Meaning | Example |
|---|---|---|
| **Loan** | Money borrowed from the bank, repaid with interest | Personal loan of ₹3 lakh |
| **Principal** | The original amount borrowed | ₹3,00,000 |
| **Interest rate** | % charged per year | 12.5% |
| **Tenure** | How long you take to repay | 36 months |
| **EMI** | Equated Monthly Instalment — the fixed amount paid every month | ₹10,036 per month |
| **Outstanding** | Amount still to be repaid today | ₹1,20,000 |
| **Overdue days** | How many days an EMI is late | 45 days |
| **NPA** | Non-Performing Asset — a loan overdue for **more than 90 days**. A bad loan; the bank may lose this money | Overdue 120 days → NPA |
| Loan types | Home, Personal, Vehicle, Education, Gold | |

### A5. Identity and other terms
| Term | Meaning |
|---|---|
| **KYC** | Know Your Customer — the bank must verify identity before opening an account |
| **PAN** | Permanent Account Number — a 10-character tax ID. One per person. *Same PAN twice = same person entered twice* |
| **IFSC** | 11-character code that identifies a bank branch (used in NEFT/RTGS) |
| **Dormant account** | An account with no customer activity for a long time |
| **Debit card / Credit card** | Debit card spends your own money; credit card spends the bank's money up to a **credit limit** |

---

## Part B — The database world explained

### B1. Data and information
- **Data** = raw facts: `C00451`, `Priya`, `2025-03-14`, `1450.00`, `UPI`.
- **Information** = data with meaning: *"Priya paid ₹1,450 by UPI on 14 March."*
- Every time you pay, book, order or log in, an app **writes a row of data** somewhere. That "somewhere" is a database.

### B2. From a notebook to a database
| Stage | Example | Problem |
|---|---|---|
| Notebook / register | Shop owner writes sales by hand | Can't search, can't total quickly |
| Excel | Same data in sheets | Row limit, one user at a time, no rules, files get copied and emailed |
| **Database** | Data stored in organised tables managed by software | Built for size, many users, rules, and fast questions |

### B3. The names that confuse everyone — decoded
| Term | What it is | Analogy |
|---|---|---|
| **Database** | An organised collection of related tables, e.g. `trustbank` | A **library** of books |
| **Table** | Rows and columns about one thing (customers, accounts) | One **bookshelf** |
| **Row (record)** | One item — one customer | One **book** |
| **Column (field)** | One property, with a fixed data type — city, amount | A **label** every book has (title, author) |
| **DBMS** | **D**ata**b**ase **M**anagement **S**ystem — the *software* that stores data, applies rules and answers requests | The **librarian** who manages the library |
| **RDBMS** | **Relational** DBMS — stores data in **tables that are related** through keys | A librarian who keeps a catalogue linking books, authors and members |
| **SQL** | **S**tructured **Q**uery **L**anguage — the *language* you use to talk to an RDBMS | The **request slip** you hand the librarian |
| **MySQL** | One popular RDBMS *product* (free, open source, owned by Oracle) | One particular librarian's office |
| **MySQL Server** | The MySQL program running in the background that owns the data and does the work | The librarian at the desk, always on duty |
| **MySQL Workbench** | A *tool* (application with a window) where you type SQL and see results | The **counter window** where you hand over the slip |
| **Query** | One request written in SQL | One request slip |

**Most common confusion:** *SQL is the language; MySQL is the software that understands it.* Other RDBMS products — PostgreSQL, Oracle, Microsoft SQL Server, SQLite — understand the same SQL with small differences. Learn SQL once, use it everywhere.

### B4. Client–server architecture
A **server** is a program (and often a dedicated computer) that **waits for requests and serves answers**. A **client** is any program that **sends requests**.

Restaurant analogy:

| Restaurant | Database world |
|---|---|
| You, the customer | **Client** — Workbench, a mobile app, Power BI, a Python program |
| Your order | **SQL query** |
| The waiter | The **connection** (address + port + username/password) |
| The kitchen | **MySQL Server** — prepares the answer |
| The store room | The **database** on disk |
| The plate that comes back | The **result** (rows and columns) |

```mermaid
flowchart LR
    A[MySQL Workbench<br/>client] -- SQL query --> S[(MySQL Server)]
    B[Bank mobile app<br/>client] -- SQL --> S
    C[ATM / branch system<br/>client] -- SQL --> S
    D[Power BI<br/>client] -- SQL --> S
    S --- DB[(trustbank database<br/>tables on disk)]
    S -- results --> A
```

- **Many clients, one server:** the app, ATMs, branch staff and analysts all use the same server at the same time. That is why there is only one version of the truth — no emailed copies.
- **In class**, the server runs on your own computer. Its address is **`localhost`** (or `127.0.0.1`) on **port 3306**, and you log in as **`root`** with the password you set.
- **In a company**, the server runs on a separate machine or in the cloud; you connect to it with an address, a username and a password given by the database team.
- **Workbench is not the database.** If you close Workbench, the data is still safe on the server. If the server is stopped, Workbench can't connect.

### B5. Keys — how tables are connected
| Term | Meaning | TrustBank example |
|---|---|---|
| **Primary key (PK)** | A column whose value is unique for every row and never empty | `customer_id` in customers |
| **Foreign key (FK)** | A column that holds the primary key of another table, creating a link | `customer_id` in accounts points to customers |
| **Relationship** | "One customer → many accounts" (one-to-many) | |

This is exactly the column you used for VLOOKUP in Excel — but now the database **guarantees** the link is valid.

### B6. What SQL commands look like (just recognise them)
```sql
SHOW DATABASES;                 -- list databases on the server
USE trustbank;                  -- choose one
SHOW TABLES;                    -- list its tables
DESCRIBE customers;             -- see a table's columns and types
SELECT * FROM branches;         -- read all rows of a table
```

### B7. Where you will use SQL
Data Analyst (pull data for reports and dashboards) · AI/ML Engineer (build training datasets) · SQL/Database Developer (design and tune databases) · Software/Backend Developer (apps store and read data through SQL). SQL is asked in almost every interview for these roles.

---

## Check yourself (Slido on Day 8)
1. What is the difference between a debit and a credit transaction?
2. Why does a bank like a high CASA ratio?
3. When does a loan become an NPA?
4. What is the difference between SQL and MySQL?
5. Is MySQL Workbench the database? What happens to the data if you close it?
6. In the restaurant analogy, what is the kitchen and what is the waiter?
7. Which column links the accounts table to the customers table?
