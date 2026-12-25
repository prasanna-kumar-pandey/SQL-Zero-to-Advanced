-- Day 103 · CROSS APPLY and OUTER APPLY (LATERAL Joins) — Unpivot columns into rows and name a calculation once
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Each order's two dates as separate rows
SELECT o.OrderID, d.DateType, d.TheDate
FROM Orders AS o
CROSS APPLY (VALUES ('Ordered', o.OrderDate), ('Shipped', o.ShipDate)) AS d(DateType, TheDate)
WHERE o.OrderID <= 1003
ORDER BY o.OrderID, d.DateType;

-- Compute the order value once, then use it in SELECT, WHERE and ORDER BY
SELECT o.OrderID, p.ProductName, calc.OrderValue
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
CROSS APPLY (SELECT o.Quantity * p.Price AS OrderValue) AS calc
WHERE calc.OrderValue > 20000
ORDER BY calc.OrderValue DESC;
