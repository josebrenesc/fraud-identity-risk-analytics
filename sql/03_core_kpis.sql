-- Core KPIs

SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_usd), 2) AS total_transaction_value_usd,
    SUM(confirmed_fraud) AS confirmed_fraud_cases,
    ROUND(100.0 * SUM(confirmed_fraud) / COUNT(*), 3) AS fraud_rate_pct
FROM transactions;

SELECT
    investigation_outcome,
    COUNT(*) AS case_count,
    ROUND(SUM(fraud_loss_usd), 2) AS fraud_loss_usd,
    ROUND(SUM(recovered_amount_usd), 2) AS recovered_amount_usd,
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours
FROM investigations
GROUP BY investigation_outcome
ORDER BY case_count DESC;

SELECT
    SUBSTR(transaction_datetime, 1, 7) AS month,
    COUNT(*) AS transactions,
    SUM(confirmed_fraud) AS confirmed_fraud_cases,
    ROUND(100.0 * SUM(confirmed_fraud) / COUNT(*), 3) AS fraud_rate_pct
FROM transactions
GROUP BY SUBSTR(transaction_datetime, 1, 7)
ORDER BY month;

SELECT
    decision,
    COUNT(*) AS verifications,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_pct
FROM identity_verifications
GROUP BY decision
ORDER BY verifications DESC;
