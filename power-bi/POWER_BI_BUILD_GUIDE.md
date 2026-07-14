# Power BI Build Guide

## Import cleaned CSV files

- customers_clean.csv
- accounts_clean.csv
- devices_clean.csv
- transactions_clean.csv
- identity_verifications_clean.csv
- fraud_alerts_clean.csv
- investigations_clean.csv

Rename the tables to Customers, Accounts, Devices, Transactions,
Identity_Verifications, Fraud_Alerts, and Investigations.

## Relationships

- Customers[customer_id] → Accounts[customer_id]
- Customers[customer_id] → Devices[customer_id]
- Customers[customer_id] → Identity_Verifications[customer_id]
- Accounts[account_id] → Transactions[account_id]
- Transactions[transaction_id] → Fraud_Alerts[transaction_id]
- Fraud_Alerts[alert_id] → Investigations[alert_id]

Use one-to-many, single-direction relationships.

## Pages

1. Executive Overview
2. Fraud Trends
3. Alert Performance
4. Investigation Operations
5. Identity Verification

Use the measures in `measures.dax`.
