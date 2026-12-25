-- Day 066 · Window Aggregate Functions: AVG — Above or below the average
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName, Department, Salary,
    AVG(Salary) OVER ()                         AS CompanyAvg,
    AVG(Salary) OVER (PARTITION BY Department)  AS DeptAvg,
    CASE WHEN Salary > AVG(Salary) OVER (PARTITION BY Department) THEN 'above' ELSE 'not above' END AS VsDept
FROM Employees
ORDER BY Department, Salary DESC;
