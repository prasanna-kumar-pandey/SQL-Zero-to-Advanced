-- Day 077 · Correlated Subqueries and EXISTS — Above the department average
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT e.FirstName, e.Department, e.Salary
FROM Employees AS e
WHERE e.Salary > (
    SELECT AVG(x.Salary)
    FROM Employees AS x
    WHERE x.Department = e.Department
);
