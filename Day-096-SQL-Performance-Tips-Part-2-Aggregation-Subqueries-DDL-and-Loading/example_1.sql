-- Day 096 · SQL Performance Tips (Part 2): Aggregation, Subqueries, DDL and Loading — UNION ALL when duplicates cannot occur
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Different years cannot overlap, so UNION's duplicate check is wasted work
SELECT OrderID, Sales FROM Orders WHERE OrderDate >= '2025-01-01'
UNION ALL
SELECT OrderID, Sales FROM OrdersArchive WHERE OrderDate < '2025-01-01';
