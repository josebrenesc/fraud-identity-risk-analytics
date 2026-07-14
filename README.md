# Fraud & Identity Risk Analytics

End-to-end portfolio project using **SQL, Python, Excel, SQLite, and Power BI**.

> **Disclosure:** Veridian Digital Finance and all records are fictional.
> The dataset is synthetic and exists only for learning and portfolio use.

## Portfolio snapshot

| Metric | Result |
|---|---:|
| Cleaned transactions | 60,000 |
| Fraud alerts | 18,835 |
| Confirmed fraud cases | 1,445 |
| Fraud rate | 2.41% |
| Confirmed fraud loss | $291,050.73 |
| Recovery rate | 30.6% |
| False-positive rate | 83.6% |
| Average resolution time | 25.1 hours |
| Open investigations | 3,809 |


## Excel dashboard preview

![Excel dashboard preview](images/excel_dashboard_preview.png)

## Business questions

- Which channels show the highest fraud rate?
- Which alert rules have the highest precision?
- Where are false positives increasing workload?
- Which team has the largest backlog?
- How much fraud loss is recovered?
- What share of identity verifications requires manual review?

## Tools demonstrated

- SQL
- Python and pandas
- Excel
- Power BI and DAX
- SQLite
- GitHub documentation

## Data model

```mermaid
erDiagram
    CUSTOMERS ||--o{ ACCOUNTS : owns
    CUSTOMERS ||--o{ DEVICES : uses
    CUSTOMERS ||--o{ IDENTITY_VERIFICATIONS : completes
    ACCOUNTS ||--o{ TRANSACTIONS : contains
    TRANSACTIONS ||--o| FRAUD_ALERTS : may_trigger
    FRAUD_ALERTS ||--|| INVESTIGATIONS : creates
```

## Key findings

- **E-commerce** had the highest synthetic fraud rate:
  **2.95%**.
- **High-Value Cross-Border** had the highest alert precision:
  **9.7%**.
- Peak fraud loss occurred in **2026-03**.
- **Team Atlas** had the highest backlog rate.

## Recommended order

1. [`START_HERE.md`](START_HERE.md)
2. [`documentation/BUSINESS_CASE.md`](documentation/BUSINESS_CASE.md)
3. [`data_dictionary.md`](data_dictionary.md)
4. [`sql/`](sql/)
5. [`python/`](python/)
6. [`excel/`](excel/)
7. [`power-bi/`](power-bi/)
8. [`documentation/INTERVIEW_GUIDE.md`](documentation/INTERVIEW_GUIDE.md)

## Run Python

```bash
pip install -r python/requirements.txt
python python/analysis_pipeline.py
```

## Query SQLite

Open `data/processed/fraud_identity_risk.db` with DB Browser for SQLite and run
the scripts in the `sql` folder.

## Limitation

The generating process intentionally creates analytical patterns. Results do not
represent a real company, validate a production model, or establish causality.
