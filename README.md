#  HR Analytics – Employee Attrition (SQL Project)

## Overview
This project analyzes HR data from 1,470 employees to uncover patterns in **employee attrition** (turnover).  
The goal is to help HR teams understand **why employees leave**, identify high-risk departments/roles, and take data-driven actions to improve employee retention.

## Dataset
- **Source:** [IBM HR Analytics Employee Attrition Dataset](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
- **Rows:** 1,470  
- **Columns:** 35 (Demographics, Job Roles, Income, Satisfaction Scores, Attrition Flag)

## Tools & Skills Used
- **SQL (PostgreSQL):** CTEs, Window Functions, CASE statements, Aggregations
- **Data Cleaning:** Imported CSV data, standardized column data types
- **Exploratory Analysis:** Attrition by department, job role, age, salary, overtime
- **Business Insights:** Identified key drivers of employee turnover

## Business Questions Answered
- What is the **overall attrition rate** in the company?
- Which **departments and job roles** have the highest attrition?
- Are **younger employees** leaving more than experienced ones?
- Does **salary or overtime** impact attrition?
- Are employees with **low job satisfaction** or **no promotions** more likely to leave?
- How does **tenure (YearsAtCompany)** affect attrition?

## SQL Queries
All queries are available in [`analysis_queries.sql`](./analysis_queries.sql).  
Example query for attrition by department:

```sql
SELECT 
    department,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition_count,
    ROUND(100.0 * COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY department
ORDER BY attrition_rate DESC;
```

## Sample Insights
- **Overall Attrition Rate:** ~16% (slightly above industry average)
- **Highest Attrition Department:** Sales → requires targeted retention strategies
- **Tenure Impact:** 45% of leavers had less than 2 years of experience
- **Salary Impact:** Average salary of leavers was lower than stayers
- **Work-Life Balance:** Employees working overtime had significantly higher attrition

## Key Learnings
- Practiced importing and structuring real-world HR datasets into a relational database
- Learned to write **CTEs**, **window functions**, and advanced **GROUP BY** queries
- Discovered how data storytelling can help HR teams make informed decisions



 **Author:** [Shubham Mishra](https://github.com/Shubham-4901)  
 **Contact:** shubhamdmishra2968@gmail.com  
