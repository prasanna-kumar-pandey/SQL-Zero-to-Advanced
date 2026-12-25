-- Day 036 · RIGHT JOIN — RIGHT JOIN with employees
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Every employee, with the orders they handled
SELECT e.FirstName, e.Department, o.OrderID
FROM Orders AS o
RIGHT JOIN Employees AS e ON o.SalesPersonID = e.EmployeeID
ORDER BY e.EmployeeID;
