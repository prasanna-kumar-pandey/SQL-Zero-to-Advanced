-- Day 067 · Window Aggregate Functions: MIN and MAX — Highest and lowest per group
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName, Department, Salary,
    MAX(Salary) OVER (PARTITION BY Department) AS DeptMax,
    MIN(Salary) OVER (PARTITION BY Department) AS DeptMin,
    MAX(Salary) OVER () - Salary               AS GapToTopEarner
FROM Employees
ORDER BY Department;
