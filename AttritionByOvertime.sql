--Attrition by Overtime
SELECT 
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END)
        / COUNT(*),
    2) AS attrition_rate
FROM HRAttrition
GROUP BY OverTime
ORDER BY OverTime DESC;