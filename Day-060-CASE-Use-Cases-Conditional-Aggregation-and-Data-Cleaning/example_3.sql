-- Day 060 · CASE Use Cases: Conditional Aggregation and Data Cleaning — Grouping by CASE buckets and cleaning values
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    CASE WHEN Salary >= 90000 THEN 'High'
         WHEN Salary >= 70000 THEN 'Medium'
         ELSE 'Low' END              AS SalaryBand,
    COUNT(*)                         AS Employees,
    AVG(Salary)                      AS AvgSalary
FROM Employees
GROUP BY CASE WHEN Salary >= 90000 THEN 'High'
              WHEN Salary >= 70000 THEN 'Medium'
              ELSE 'Low' END;

SELECT Raw,
       CASE WHEN UPPER(TRIM(Raw)) IN ('IN', 'IND', 'INDIA') THEN 'India'
            WHEN UPPER(TRIM(Raw)) IN ('US', 'USA', 'UNITED STATES') THEN 'USA'
            ELSE 'Other' END AS CleanCountry
FROM (VALUES ('india'), (' IND'), ('US'), ('United States'), ('Nepal')) AS t(Raw);
