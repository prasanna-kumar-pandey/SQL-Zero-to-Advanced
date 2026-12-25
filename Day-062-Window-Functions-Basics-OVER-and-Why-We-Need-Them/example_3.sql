-- Day 062 · Window Functions Basics: OVER and Why We Need Them — Filtering on a window result needs a subquery
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Orders whose sales are above their product's average
SELECT *
FROM (
    SELECT OrderID, ProductID, Sales,
           AVG(Sales) OVER (PARTITION BY ProductID) AS ProductAvg
    FROM Orders
) AS t
WHERE Sales > ProductAvg;
