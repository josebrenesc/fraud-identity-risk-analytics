-- Data quality checks

SELECT transaction_id, COUNT(*) AS duplicate_count
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS invalid_amount_rows
FROM transactions
WHERE amount_usd IS NULL OR amount_usd <= 0;

SELECT COUNT(*) AS orphan_alerts
FROM fraud_alerts a
LEFT JOIN transactions t ON a.transaction_id = t.transaction_id
WHERE t.transaction_id IS NULL;

SELECT investigation_id, investigation_outcome, closed_datetime
FROM investigations
WHERE investigation_outcome <> 'Pending'
  AND closed_datetime IS NULL;

SELECT country, COUNT(*) AS row_count
FROM transactions
GROUP BY country
ORDER BY country;
