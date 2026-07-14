# Interview Guide

## 30-second explanation

I built an end-to-end fraud and identity risk analytics project using a synthetic
digital-finance dataset. I cleaned relational data, created a SQLite database,
wrote SQL analyses, used Python for reproducible KPIs, and designed Excel and
Power BI reporting.

## Two-minute explanation

The fictional company needed to understand both fraud exposure and the operational
cost of investigating alerts. I cleaned duplicate records, standardized country
codes, handled missing device IDs, and validated transaction amounts.

The final dataset contained **60,000 transactions**. Using SQL and
Python, I calculated a **2.41% fraud rate**, analyzed **18,835
alerts**, and compared alert precision, false positives, loss, recovery, and team
backlog. **E-commerce** had the highest synthetic fraud rate, while
**High-Value Cross-Border** had the strongest alert precision.

I would not automatically block the highest-risk channel. I would compare rate,
volume, loss, customer friction, and control cost before changing policy.

## Practice questions

- Why did you use synthetic data?
- How did you validate quality?
- What is alert precision?
- Why can a high fraud rate be misleading?
- What would you add with production data?
- What is the project's biggest limitation?

## Technical exercises

1. Calculate fraud rate by country and month.
2. Add average loss per confirmed case in DAX.
3. Filter the Python analysis to cross-border transactions.
4. Compare resolution time by priority.
5. Explain how a many-to-many relationship can create incorrect totals.
