create database HR_Analytics
use HR_Analytics

SELECT TOP 10 * from HRAttrition
SELECT COUNT(*) AS total_rows FROM HRAttrition;

SELECT COUNT(DISTINCT EmployeeNumber) as UNIQUE_EMPLOYEE FROM HRAttrition;

--Checking for Nulls
SELECT 
    SUM(CASE WHEN Attrition IS NULL THEN 1 ELSE 0 END) AS Attrition_nulls,
    SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS Department_nulls,
    SUM(CASE WHEN MonthlyIncome IS NULL THEN 1 ELSE 0 END) AS Income_nulls
FROM HRAttrition;

--Value Distribution of Categorical Columns
SELECT Attrition, COUNT(*) AS cnt FROM HRAttrition
GROUP BY Attrition;

SELECT Department, COUNT(*) AS cnt FROM HRAttrition
GROUP BY Department
ORDER BY cnt DESC;

--Numerical analysis of well, numerical columns
SELECT 
    MIN(MonthlyIncome) AS min_income,
    MAX(MonthlyIncome) AS max_income,
    AVG(MonthlyIncome) AS avg_income,
    STDEV(MonthlyIncome) AS stddev_income
FROM HRAttrition;

SELECT 
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    AVG(Age) AS avg_age,
    STDEV(Age) AS stddev_age
FROM HRAttrition;

SELECT 
    MIN(YearsAtCompany) AS min_YaC,
    MAX(YearsAtCompany) AS max_YaC,
    AVG(YearsAtCompany) AS avg_YaC,
    STDEV(YearsAtCompany) AS stddev_YaC
FROM HRAttrition;

SELECT 
    Attrition,
    AVG(MonthlyIncome) AS avg_income,
    AVG(Age) AS avg_age,
    AVG(YearsAtCompany) AS avg_tenure
FROM HRAttrition
GROUP BY Attrition;

--Relationship between Income and Job Level
SELECT JobLevel, 
       MIN(MonthlyIncome) as minIncome, 
       MAX(MonthlyIncome) as maxincome
FROM HRAttrition
GROUP BY JobLevel
ORDER BY JobLevel;
--theres a monotonic increase as expected


-- Overall attrition rate
SELECT 
  Attrition,
  COUNT(*) AS total,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM HRAttrition
GROUP BY Attrition

--Factors driving attrition
SELECT OverTime, Attrition, COUNT(*) AS cnt
FROM HRAttrition
GROUP BY OverTime, Attrition
ORDER BY OverTime;

SELECT 
    CASE 
        WHEN DistanceFromHome <= 5 THEN 'Near'
        WHEN DistanceFromHome <= 15 THEN 'Medium'
        ELSE 'Far'
    END AS distance_bucket,
    Attrition,
    COUNT(*) AS cnt
FROM HRAttrition
GROUP BY 
    CASE 
        WHEN DistanceFromHome <= 5 THEN 'Near'
        WHEN DistanceFromHome <= 15 THEN 'Medium'
        ELSE 'Far'
    END,
    Attrition;

--Checking For Outliers
SELECT TOP 10 *
FROM HRAttrition
ORDER BY MonthlyIncome DESC;

SELECT MAX(Age) FROM HRAttrition AS Maxage;


-- Attrition by Department
SELECT 
  Department,
  COUNT(*) AS total_employees,
  SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END) AS left_count,
  ROUND(SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
FROM HRAttrition
GROUP BY Department
ORDER BY attrition_rate DESC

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

--Atrition by Marital status:
SELECT 
    MaritalStatus,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END)
        / COUNT(*),
    2) AS attrition_rate
FROM HRAttrition
GROUP BY MaritalStatus
ORDER BY attrition_rate DESC;

--Atrition by Monthly Travel Income
SELECT 
    Attrition,
    ROUND(AVG(MonthlyIncome), 2) AS avg_income,
	Count(*) AS Cnt
FROM HRAttrition
GROUP BY Attrition;
--
--Attrition by AGE Group- important
SELECT  CASE
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age BETWEEN 30 AND 40 THEN '30-40'
        WHEN Age BETWEEN 41 AND 50 THEN '41-50'
        ELSE '50+'
    END AS age_group,
    COUNT(*) AS total_employees,
	SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END) AS left_count,
	ROUND(100.0 * SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END)/ COUNT(*), 2) AS attrition_rate
FROM HRAttrition
GROUP BY 
    CASE
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age BETWEEN 30 AND 40 THEN '30-40'
        WHEN Age BETWEEN 41 AND 50 THEN '41-50'
        ELSE '50+'
    END
ORDER BY attrition_rate DESC;

--Atrition by years spent at company
SELECT 
    CASE
        WHEN YearsAtCompany <= 2 THEN '0-2 Years'
        WHEN YearsAtCompany <= 5 THEN '3-5 Years'
        WHEN YearsAtCompany <= 10 THEN '6-10 Years'
        ELSE '10+ Years'
    END AS tenure_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END) AS left_count,
    ROUND(100.0 * SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END)/ COUNT(*), 2) AS attrition_rate
FROM HRAttrition
GROUP BY 
    CASE
        WHEN YearsAtCompany <= 2 THEN '0-2 Years'
        WHEN YearsAtCompany <= 5 THEN '3-5 Years'
        WHEN YearsAtCompany <= 10 THEN '6-10 Years'
        ELSE '10+ Years'
    END
ORDER BY attrition_rate DESC;

--Attrition by Job Satisfaction
SELECT 
    JobSatisfaction,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END) AS left_count,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = '1' THEN 1 ELSE 0 END)
        / COUNT(*),
    2) AS attrition_rate
FROM HRAttrition
GROUP BY JobSatisfaction
ORDER BY attrition_rate DESC;
--As expected, employees with lower satisfaction leave more frequently;

SELECT TOP 10
    EmployeeNumber,
    JobRole,
    Department,
    MonthlyIncome
FROM HRAttrition
ORDER BY MonthlyIncome DESC;

--Employees working overtime sorted by Department
SELECT 
    Department,
    SUM(CASE WHEN OverTime = '1' THEN 1 ELSE 0 END) AS overtime_employees,
    COUNT(*) AS total_employees,
    ROUND(100.0 * SUM(CASE WHEN OverTime = '1' THEN 1 ELSE 0 END)/ COUNT(*), 2) AS overtime_percentage
FROM HRAttrition
GROUP BY Department
ORDER BY overtime_percentage DESC;

---
SELECT 
    Department,
    Attrition,
    ROUND(AVG(MonthlyIncome), 2) AS avg_income
FROM HRAttrition
GROUP BY Department, Attrition
ORDER BY Department;

--Salary Rank
WITH salary_rank AS
( SELECT EmployeeNumber, Department, MonthlyIncome,
  RANK() OVER (
            PARTITION BY Department
            ORDER BY MonthlyIncome DESC
        ) AS salary_rank
  FROM HRAttrition
)
SELECT *
FROM salary_rank
WHERE salary_rank <= 3;

---Check attrition per department vs company average
WITH dept_rates AS
(SELECT Department, 100.0 * SUM( CASE WHEN Attrition = '1' THEN 1 ELSE 0 END) / COUNT(*) AS attrition_rate
 FROM HRAttrition
 GROUP BY Department
),
company_avg AS
(
    SELECT AVG(attrition_rate) AS avg_rate
    FROM dept_rates
)

SELECT 
    d.Department,
    d.attrition_rate
FROM dept_rates d
CROSS JOIN company_avg c
WHERE d.attrition_rate > c.avg_rate;

--Flagging attrition-risk employees using lower values of Overtime, JobSatisfaction and YearsAtCompany
WITH risk_employees AS
 ( SELECT  EmployeeNumber, Department, JobRole, MonthlyIncome, OverTime, JobSatisfaction, YearsAtCompany,
   CASE WHEN OverTime = '1'
                 AND JobSatisfaction <= 2
                 AND YearsAtCompany < 3
            THEN 'High Risk'

            ELSE 'Normal'
        END AS risk_flag

    FROM HRAttrition
)

SELECT 
    risk_flag,
    COUNT(*) AS employee_count
FROM risk_employees
GROUP BY risk_flag;

SELECT OverTime, COUNT(*) FROM HRAttrition GROUP BY OverTime
SELECT Attrition, COUNT(*) FROM HRAttrition GROUP BY Attrition