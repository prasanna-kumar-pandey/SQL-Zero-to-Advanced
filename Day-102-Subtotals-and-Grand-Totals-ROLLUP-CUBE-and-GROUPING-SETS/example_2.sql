-- Day 102 · Subtotals and Grand Totals: ROLLUP, CUBE and GROUPING SETS — CUBE: every combination, then keep only the levels you need
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT c.Country, o.OrderStatus, SUM(o.Sales) AS TotalSales,
       GROUPING_ID(c.Country, o.OrderStatus) AS LevelId
FROM Orders AS o
JOIN Customers AS c ON o.CustomerID = c.CustomerID
GROUP BY CUBE(c.Country, o.OrderStatus)
ORDER BY LevelId, c.Country, o.OrderStatus;

-- Only the per-status totals (Country rolled up, Status not): LevelId = 2
SELECT o.OrderStatus, SUM(o.Sales) AS TotalSales
FROM Orders AS o
JOIN Customers AS c ON o.CustomerID = c.CustomerID
GROUP BY CUBE(c.Country, o.OrderStatus)
HAVING GROUPING_ID(c.Country, o.OrderStatus) = 2;
