-- Day 033 · Combining Data: Joins vs Set Operators — A first join
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    o.OrderID,
    c.FirstName,
    o.Sales
FROM Orders AS o
INNER JOIN Customers AS c
    ON o.CustomerID = c.CustomerID;
