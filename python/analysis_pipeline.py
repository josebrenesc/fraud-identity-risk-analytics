"""
Run from the project root:
    python python/analysis_pipeline.py
"""
from pathlib import Path
import sqlite3
import pandas as pd

PROJECT_ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = PROJECT_ROOT / "data" / "processed"

transactions = pd.read_csv(
    DATA_DIR / "transactions_clean.csv",
    parse_dates=["transaction_datetime"],
)
alerts = pd.read_csv(
    DATA_DIR / "fraud_alerts_clean.csv",
    parse_dates=["alert_datetime"],
)
investigations = pd.read_csv(
    DATA_DIR / "investigations_clean.csv",
    parse_dates=["opened_datetime", "closed_datetime"],
)

assert transactions["transaction_id"].is_unique
assert alerts["alert_id"].is_unique
assert investigations["investigation_id"].is_unique
assert transactions["amount_usd"].gt(0).all()

total_transactions = len(transactions)
confirmed_fraud_cases = int(transactions["confirmed_fraud"].sum())
fraud_rate = confirmed_fraud_cases / total_transactions
total_loss = investigations["fraud_loss_usd"].sum()
total_recovered = investigations["recovered_amount_usd"].sum()
recovery_rate = total_recovered / total_loss if total_loss else 0

print(f"Transactions: {total_transactions:,}")
print(f"Confirmed fraud cases: {confirmed_fraud_cases:,}")
print(f"Fraud rate: {fraud_rate:.2%}")
print(f"Fraud loss: ${total_loss:,.2f}")
print(f"Recovery rate: {recovery_rate:.2%}")

transactions["month"] = transactions["transaction_datetime"].dt.to_period("M").astype(str)
monthly = transactions.groupby("month", as_index=False).agg(
    total_transactions=("transaction_id", "count"),
    confirmed_fraud_cases=("confirmed_fraud", "sum"),
    transaction_value_usd=("amount_usd", "sum"),
)
monthly["fraud_rate"] = monthly["confirmed_fraud_cases"] / monthly["total_transactions"]
monthly.to_csv(DATA_DIR / "python_monthly_summary.csv", index=False)

channel = transactions.groupby("channel", as_index=False).agg(
    total_transactions=("transaction_id", "count"),
    confirmed_fraud_cases=("confirmed_fraud", "sum"),
    transaction_value_usd=("amount_usd", "sum"),
)
channel["fraud_rate"] = channel["confirmed_fraud_cases"] / channel["total_transactions"]
channel.to_csv(DATA_DIR / "python_channel_summary.csv", index=False)

database = sqlite3.connect(DATA_DIR / "fraud_identity_risk.db")
query = """
SELECT
    a.rule_name,
    COUNT(*) AS total_alerts,
    SUM(CASE WHEN i.investigation_outcome = 'Confirmed Fraud' THEN 1 ELSE 0 END)
        AS confirmed_fraud
FROM fraud_alerts a
JOIN investigations i ON a.alert_id = i.alert_id
GROUP BY a.rule_name
ORDER BY confirmed_fraud DESC;
"""
rule_summary = pd.read_sql_query(query, database)
database.close()
print("\nAlert-rule summary:")
print(rule_summary.to_string(index=False))
