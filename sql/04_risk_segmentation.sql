-- Risk segmentation

SELECT
    channel,
    COUNT(*) AS total_transactions,
    SUM(confirmed_fraud) AS confirmed_fraud_cases,
    ROUND(100.0 * SUM(confirmed_fraud) / COUNT(*), 3) AS fraud_rate_pct,
    ROUND(SUM(CASE WHEN confirmed_fraud = 1 THEN amount_usd ELSE 0 END), 2)
        AS fraudulent_transaction_value
FROM transactions
GROUP BY channel
ORDER BY fraud_rate_pct DESC;

SELECT
    is_cross_border,
    CASE WHEN device_id = 'UNKNOWN' THEN 'Unknown device' ELSE 'Known device' END AS device_status,
    CASE WHEN failed_login_attempts_24h >= 3 THEN '3+ failed logins' ELSE '<3 failed logins' END AS login_risk,
    COUNT(*) AS transactions,
    SUM(confirmed_fraud) AS confirmed_fraud_cases,
    ROUND(100.0 * SUM(confirmed_fraud) / COUNT(*), 3) AS fraud_rate_pct
FROM transactions
GROUP BY is_cross_border, device_status, login_risk
HAVING COUNT(*) >= 50
ORDER BY fraud_rate_pct DESC;

SELECT
    a.rule_name,
    COUNT(*) AS total_alerts,
    SUM(CASE WHEN i.investigation_outcome = 'Confirmed Fraud' THEN 1 ELSE 0 END) AS confirmed_fraud,
    SUM(CASE WHEN i.investigation_outcome = 'False Positive' THEN 1 ELSE 0 END) AS false_positives,
    ROUND(
        100.0 * SUM(CASE WHEN i.investigation_outcome = 'Confirmed Fraud' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS alert_precision_pct
FROM fraud_alerts a
JOIN investigations i ON a.alert_id = i.alert_id
GROUP BY a.rule_name
ORDER BY alert_precision_pct DESC;
