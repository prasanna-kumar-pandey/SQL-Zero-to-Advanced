-- Day 079 · CTE Basics: WITH and Standalone CTEs — Filtering on a window function with a CTE
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

WITH Ranked AS (
    SELECT FirstName, Department, Salary,
           DENSE_RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS SalaryRank
    FROM Employees
)
SELECT FirstName, Department, Salary
FROM Ranked
WHERE SalaryRank = 1
ORDER BY Department;
