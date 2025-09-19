-- ================================================================
-- HR EMPLOYEE ATTRITION ANALYSIS (SQL PROJECT)
-- Author: Shubham Mishra
-- Description: SQL queries to analyze employee attrition patterns
-- ================================================================

-- 1️⃣ Overall Attrition Rate (Company Health Check)
SELECT 
    ROUND(100.0 * COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) / COUNT(*), 2) AS attrition_rate
FROM employees;

-- 2️⃣ Attrition by Department
SELECT 
    department,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition_count,
    ROUND(100.0 * COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY department
ORDER BY attrition_rate DESC;

-- 3️⃣ Attrition by Job Role (Top 3 High-Risk Roles)
SELECT 
    jobrole,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition_count,
    ROUND(100.0 * COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY jobrole
ORDER BY attrition_rate DESC
LIMIT 3;

-- 4️⃣ Attrition by Age Group
SELECT 
    CASE 
        WHEN age < 25 THEN '<25'
        WHEN age BETWEEN 25 AND 35 THEN '25-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        ELSE '46+'
    END AS age_group,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition_count,
    ROUND(100.0 * COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY age_group
ORDER BY attrition_rate DESC;

-- 5️⃣ Compare Average Salary (Leavers vs Stayers)
SELECT 
    attrition,
    ROUND(AVG(monthlyincome), 2) AS avg_monthly_income
FROM employees
GROUP BY attrition;

-- 6️⃣ Attrition by Years at Company (Tenure Analysis)
SELECT 
    yearsatcompany,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition_count,
    ROUND(100.0 * COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY yearsatcompany
ORDER BY yearsatcompany;

-- 7️⃣ Attrition by Overtime (Work-Life Balance Check)
SELECT 
    overtime,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition_count,
    ROUND(100.0 * COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY overtime;

-- 8️⃣ Attrition by Job Satisfaction Level
SELECT 
    jobsatisfaction,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition_count,
    ROUND(100.0 * COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY jobsatisfaction
ORDER BY jobsatisfaction;

-- 9️⃣ (Optional Advanced) Rank Departments by Attrition Rate
WITH dept_attrition AS (
    SELECT 
        department,
        ROUND(100.0 * COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) / COUNT(*), 2) AS attrition_rate
    FROM employees
    GROUP BY department
)
SELECT 
    department,
    attrition_rate,
    DENSE_RANK() OVER (ORDER BY attrition_rate DESC) AS dept_rank
FROM dept_attrition;
