---Attrition by Job roles
SELECT 
    JobRole,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END) * 100.0 
        / COUNT(*), 
    2) AS attrition_rate
FROM HRAttrition
GROUP BY JobRole
ORDER BY attrition_rate DESC;