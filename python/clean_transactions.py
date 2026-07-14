"""
Demonstrates cleaning applied to the raw transaction file.
"""
from pathlib import Path
import pandas as pd

PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW = PROJECT_ROOT / "data" / "raw"
PROCESSED = PROJECT_ROOT / "data" / "processed"

transactions = pd.read_csv(
    RAW / "transactions.csv",
    parse_dates=["transaction_datetime"],
)
print(f"Raw rows: {len(transactions):,}")

transactions = transactions.drop_duplicates(subset=["transaction_id"]).copy()
transactions["country"] = transactions["country"].str.strip().str.upper()
transactions["device_id"] = transactions["device_id"].fillna("UNKNOWN")
transactions["merchant_category"] = transactions["merchant_category"].fillna("Not Applicable")
transactions["amount_usd"] = pd.to_numeric(transactions["amount_usd"], errors="coerce")
transactions = transactions[
    transactions["amount_usd"].notna() & transactions["amount_usd"].gt(0)
]

transactions.to_csv(
    PROCESSED / "transactions_clean_from_script.csv",
    index=False,
)
print(f"Clean rows: {len(transactions):,}")
