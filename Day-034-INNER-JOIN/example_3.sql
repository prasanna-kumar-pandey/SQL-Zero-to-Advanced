-- Day 034 · INNER JOIN — Join with extra conditions
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Delivered orders with the sales person's name
SELECT o.OrderID, e.FirstName AS SalesPerson, o.Sales
FROM Orders AS o
JOIN Employees AS e
    ON o.SalesPersonID = e.EmployeeID
WHERE o.OrderStatus = 'Delivered'
ORDER BY e.FirstName;
