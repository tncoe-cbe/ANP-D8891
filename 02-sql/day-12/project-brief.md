# Module 2 SQL mini project — PayWave KPI analysis

**Due:** end of Day 14 · **Folder:** `02-sql/project/` in your repo · **Walkthrough:** 5 minutes in class

You have built the pieces over Days 7–11. Now turn them into one deliverable a regional business head could use.

## Submit
1. `01_schema.sql` — your final CREATE TABLE script (with constraints).
2. `02_data_quality.sql` — one query per issue + a summary query of counts.
3. `03_views.sql` — at least `vw_monthly_kpis` and `vw_merchant_performance` (exclude duplicate postings and non-Success payments).
4. `04_business_questions.sql` — Q1–Q7 from your BRD, each headed by a comment with the question.
5. `05_track_extension.sql` (or `.py` / `.md`) — your Could-have requirement:

| Track | Requirement |
|---|---|
| Data Analyst | BR-13: one-page management summary with two charts made from your query outputs |
| AI/ML Engineer | BR-14: `user_features` table — recency, frequency, GMV, failure rate, refund ratio, campaign flag |
| SQL / DB Developer | BR-15: indexes with EXPLAIN before/after, stored procedure for monthly merchant settlement, refund-logging trigger |
| Software / Backend Dev | BR-16: Python script with `mysql-connector-python` that runs the KPI queries and writes `kpi_report.csv` |

6. `README.md`:
```markdown
# PayWave <city> — SQL Payments Analytics
## Business context (3 lines)
## Database design (ER diagram + key decisions)
## Data quality (issue · query · count · treatment)
## KPIs (table)
## Answers to Q1–Q7 (result + recommendation each)
## Track extension
## What I would do next
```

## Rubric (100)
Schema & constraints 15 · Data-quality audit 15 · Correct queries for Q1–Q7 30 · Views & window functions 15 · Insights & recommendations 15 · Repo & README 10

## Portfolio step
Add the project to your GitHub profile README and post on LinkedIn: one finding (e.g. the bank outage week) with the query and a chart.
