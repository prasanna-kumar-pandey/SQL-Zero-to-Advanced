-- Day 042 · How to Choose the Right Join and Join Multiple Tables — The full order report from four tables
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    o.OrderID,
    o.OrderDate,
    c.FirstName    AS Customer,
    p.ProductName,
    p.Category,
    e.FirstName    AS SalesPerson,
    o.Quantity,
    o.Sales
FROM Orders AS o
LEFT JOIN Customers AS c ON o.CustomerID    = c.CustomerID
LEFT JOIN Products  AS p ON o.ProductID     = p.ProductID
LEFT JOIN Employees AS e ON o.SalesPersonID = e.EmployeeID
ORDER BY o.OrderID;
