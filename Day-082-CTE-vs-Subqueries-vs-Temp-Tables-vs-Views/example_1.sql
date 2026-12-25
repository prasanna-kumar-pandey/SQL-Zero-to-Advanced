-- Day 082 · CTE vs Subqueries vs Temp Tables vs Views — The same question as subquery and CTE
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Subquery: read inside-out
SELECT CustomerID, TotalSpent
FROM (SELECT CustomerID, SUM(Sales) AS TotalSpent FROM Orders GROUP BY CustomerID) AS t
WHERE TotalSpent > 30000;

-- CTE: read top-down
WITH t AS (SELECT CustomerID, SUM(Sales) AS TotalSpent FROM Orders GROUP BY CustomerID)
SELECT CustomerID, TotalSpent FROM t WHERE TotalSpent > 30000;
