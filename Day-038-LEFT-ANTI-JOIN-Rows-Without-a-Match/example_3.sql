-- Day 038 · LEFT ANTI JOIN: Rows Without a Match — Employees who sold nothing
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT e.EmployeeID, e.FirstName, e.Department
FROM Employees AS e
LEFT JOIN Orders AS o ON o.SalesPersonID = e.EmployeeID
WHERE o.OrderID IS NULL
ORDER BY e.EmployeeID;
