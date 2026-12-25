-- Day 059 · CASE Statement: Conditional Logic — CASE in ORDER BY and IIF
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Custom order of statuses
SELECT OrderID, OrderStatus
FROM Orders
ORDER BY CASE OrderStatus
             WHEN 'Pending' THEN 1
             WHEN 'Shipped' THEN 2
             WHEN 'Delivered' THEN 3
             ELSE 4
         END, OrderID;

SELECT ProductName, Price, IIF(Price > 10000, 'Premium', 'Standard') AS Segment
FROM Products;
