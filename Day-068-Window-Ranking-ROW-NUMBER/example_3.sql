-- Day 068 · Window Ranking: ROW_NUMBER — Removing duplicates
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- The combined order list has OrderID 1001 twice; keep one copy
SELECT OrderID, OrderDate, Sales
FROM (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY OrderID ORDER BY CreatedAt DESC) AS rn
    FROM (SELECT * FROM Orders UNION ALL SELECT * FROM OrdersArchive) AS AllOrders
) AS t
WHERE rn = 1
ORDER BY OrderID;
