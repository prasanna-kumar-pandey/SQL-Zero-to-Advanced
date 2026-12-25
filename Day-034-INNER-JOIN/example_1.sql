-- Day 034 · INNER JOIN — Customers with their orders
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    c.CustomerID,
    c.FirstName,
    o.OrderID,
    o.OrderDate,
    o.Sales
FROM Customers AS c
INNER JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID, o.OrderDate;
