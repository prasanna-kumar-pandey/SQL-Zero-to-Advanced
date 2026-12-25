-- Day 064 · Window Aggregate Functions: COUNT — Finding duplicate keys
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- OrderID 1001 appears twice when we combine both tables
SELECT *
FROM (
    SELECT OrderID, OrderDate, Sales,
           COUNT(*) OVER (PARTITION BY OrderID) AS Copies
    FROM (SELECT * FROM Orders UNION ALL SELECT * FROM OrdersArchive) AS AllOrders
) AS t
WHERE Copies > 1;
