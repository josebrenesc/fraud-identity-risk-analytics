-- Investigation operations

SELECT
    investigator_team,
    COUNT(*) AS total_cases,
    SUM(CASE WHEN investigation_outcome = 'Pending' THEN 1 ELSE 0 END) AS open_cases,
    ROUND(
        100.0 * SUM(CASE WHEN investigation_outcome = 'Pending' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS backlog_rate_pct,
    ROUND(AVG(CASE WHEN investigation_outcome <> 'Pending' THEN resolution_hours END), 2)
        AS avg_resolution_hours
FROM investigations
GROUP BY investigator_team
ORDER BY backlog_rate_pct DESC;

SELECT
    a.alert_priority,
    COUNT(*) AS closed_cases,
    ROUND(AVG(i.resolution_hours), 2) AS avg_resolution_hours,
    ROUND(MIN(i.resolution_hours), 2) AS min_resolution_hours,
    ROUND(MAX(i.resolution_hours), 2) AS max_resolution_hours
FROM fraud_alerts a
JOIN investigations i ON a.alert_id = i.alert_id
WHERE i.investigation_outcome <> 'Pending'
GROUP BY a.alert_priority
ORDER BY
    CASE a.alert_priority
        WHEN 'Critical' THEN 1
        WHEN 'High' THEN 2
        WHEN 'Medium' THEN 3
        ELSE 4
    END;
