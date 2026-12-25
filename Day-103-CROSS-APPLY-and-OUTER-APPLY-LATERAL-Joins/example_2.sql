-- Day 103 · CROSS APPLY and OUTER APPLY (LATERAL Joins) — OUTER APPLY keeps customers without orders
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Latest order of every customer (NULL for customers who never ordered)
SELECT c.FirstName, lastorder.OrderID, lastorder.OrderDate, lastorder.OrderStatus
FROM Customers AS c
OUTER APPLY (
    SELECT TOP 1 o.OrderID, o.OrderDate, o.OrderStatus
    FROM Orders AS o
    WHERE o.CustomerID = c.CustomerID
    ORDER BY o.OrderDate DESC
) AS lastorder
ORDER BY c.CustomerID;
