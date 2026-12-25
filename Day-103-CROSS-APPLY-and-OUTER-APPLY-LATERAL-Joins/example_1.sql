-- Day 103 · CROSS APPLY and OUTER APPLY (LATERAL Joins) — Top 2 orders of every customer
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT c.CustomerID, c.FirstName, t.OrderID, t.Sales
FROM Customers AS c
CROSS APPLY (
    SELECT TOP 2 o.OrderID, o.Sales
    FROM Orders AS o
    WHERE o.CustomerID = c.CustomerID          -- uses the current customer row
    ORDER BY o.Sales DESC
) AS t
ORDER BY c.CustomerID, t.Sales DESC;
-- Lukas has no orders, so he is not in the result.
