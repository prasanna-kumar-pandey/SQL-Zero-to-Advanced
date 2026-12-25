-- Day 041 · SELF JOIN: A Table Joined to Itself — Employees and their managers
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    e.EmployeeID,
    e.FirstName  AS Employee,
    m.FirstName  AS Manager
FROM Employees AS e
LEFT JOIN Employees AS m
    ON e.ManagerID = m.EmployeeID
ORDER BY e.EmployeeID;
