-- Day 081 · Recursive CTEs: Sequences and Hierarchies — The employee hierarchy with levels
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

WITH OrgChart AS (
    SELECT EmployeeID, FirstName, ManagerID, 1 AS Level,
           CAST(FirstName AS VARCHAR(200)) AS Path
    FROM Employees
    WHERE ManagerID IS NULL                         -- anchor: the top boss
    UNION ALL
    SELECT e.EmployeeID, e.FirstName, e.ManagerID, o.Level + 1,
           CAST(CONCAT(o.Path, ' > ', e.FirstName) AS VARCHAR(200))
    FROM Employees AS e
    JOIN OrgChart AS o ON e.ManagerID = o.EmployeeID   -- children of the previous level
)
SELECT EmployeeID, FirstName, Level, Path
FROM OrgChart
ORDER BY Path;
