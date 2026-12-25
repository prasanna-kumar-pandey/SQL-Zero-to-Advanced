-- Day 077 · Correlated Subqueries and EXISTS — EXISTS and NOT EXISTS
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Customers with at least one delivered order
SELECT c.FirstName
FROM Customers AS c
WHERE EXISTS (
    SELECT 1 FROM Orders AS o
    WHERE o.CustomerID = c.CustomerID AND o.OrderStatus = 'Delivered'
);

-- Employees who are not anybody's manager
SELECT e.FirstName
FROM Employees AS e
WHERE NOT EXISTS (SELECT 1 FROM Employees AS x WHERE x.ManagerID = e.EmployeeID);
