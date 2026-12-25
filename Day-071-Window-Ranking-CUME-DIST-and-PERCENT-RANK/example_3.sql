-- Day 071 · Window Ranking: CUME_DIST and PERCENT_RANK — Percentile rank of employees and the median salary
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName, Salary,
    CONCAT(CAST(ROUND(100 * PERCENT_RANK() OVER (ORDER BY Salary), 0) AS INT), ' %') AS Percentile
FROM Employees
ORDER BY Salary;
-- [SQL Server] median: SELECT DISTINCT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY Salary) OVER () FROM Employees;
