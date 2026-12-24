# Day 07 pre-read — Why SQL after Excel? (25 min)

Tomorrow starts with the **Excel assessment** (45 min), then we begin SQL. Read this tonight.

## 1. You already think in tables
Everything you did in Excel has a SQL equivalent. SQL is not a new way of thinking — it is the same analysis, written as instructions that a database runs for you.

| In Excel you… | In SQL you write… |
|---|---|
| Open a sheet | `SELECT * FROM transactions;` |
| Filter rows | `WHERE amount > 1000` |
| Sort | `ORDER BY amount DESC` |
| Remove duplicates | `SELECT DISTINCT …` |
| SUMIFS / COUNTIFS | `SUM(…)`, `COUNT(…)` with `WHERE` and `GROUP BY` |
| Pivot table | `GROUP BY branch_id, account_type` |
| VLOOKUP / XLOOKUP | `JOIN customers ON …` |
| IF / IFS | `CASE WHEN … THEN … END` |
| TRIM, UPPER, LEFT | `TRIM()`, `UPPER()`, `LEFT()` — same names |
| Power Query steps | A saved SQL script or a **view** |
| Power Pivot relationships | **Foreign keys** between tables |

## 2. So why not stay in Excel?

| Problem in Excel | How a database solves it |
|---|---|
| Max 1,048,576 rows; slows down long before that | Handles millions to billions of rows |
| One person edits at a time; copies get emailed around | Hundreds of users and apps read and write at the same time |
| Anyone can type "upi", "UPI ", or text in a number column | **Data types and constraints** reject bad data at entry |
| VLOOKUP breaks, links break | Relationships are part of the design (keys) |
| Hard to repeat the same analysis next month | Save the query once, run it any time |
| No control over who sees what | User accounts and permissions |

**Real example:** a bank like the one in our next case study records every UPI payment, ATM withdrawal and salary credit — tens of thousands per branch per year. No bank keeps that in Excel. Apps write it into a database, and analysts query it with SQL.

**Excel is still useful:** it is excellent for the last step — a quick chart or a table for a manager. The usual workflow in companies is: **database → SQL → result → Excel / Power BI**.

## 3. Words you need tomorrow

| Term | Meaning | Excel comparison |
|---|---|---|
| **Database** | An organised collection of related tables | A workbook |
| **Table** | Rows and columns about one thing (customers, accounts) | A sheet that is an Excel Table |
| **Row / record** | One item (one customer) | A row |
| **Column / field** | One attribute, with a fixed **data type** | A column — but it can only hold one type |
| **Primary key (PK)** | Column that uniquely identifies each row | A unique ID column |
| **Foreign key (FK)** | Column that points to a PK in another table | The column you used for VLOOKUP |
| **DBMS / RDBMS** | Software that stores and manages databases (relational = tables + keys) | Excel itself |
| **SQL** | Structured Query Language — the language to talk to an RDBMS | Formulas |
| **MySQL** | A popular free RDBMS used by many companies | — |

## 4. What is a "server"?
MySQL runs as a **server**: a program that sits in the background, owns the data and waits for requests. You don't open the data file directly — you connect to the server with a **client** and send SQL.

```
  You (MySQL Workbench = client)  ──SQL──►  MySQL Server  ──►  data on disk
                                  ◄─results─
```

- In class the server runs on your own computer (`localhost`, port `3306`).
- In a company the server is a separate machine (or cloud service like AWS RDS); many people and apps connect to it at once.
- Workbench is just the window you type in. The server does the work.

## 5. The SQL statement families (just recognise them)

| Family | What it does | Commands |
|---|---|---|
| DDL — Data Definition | Build the structure | `CREATE`, `ALTER`, `DROP`, `TRUNCATE` |
| DML — Data Manipulation | Change the data | `INSERT`, `UPDATE`, `DELETE` |
| DQL — Data Query | Read the data | `SELECT` |
| DCL / TCL | Permissions / transactions | `GRANT`, `REVOKE` / `COMMIT`, `ROLLBACK` |

## Before tomorrow
Install **MySQL Server 8** and **MySQL Workbench** using [`mysql-setup-guide.md`](mysql-setup-guide.md). If it fails, note the error and bring it — we'll fix it in class.
