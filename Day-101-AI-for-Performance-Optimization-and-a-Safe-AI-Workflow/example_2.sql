-- Day 101 · AI for Performance Optimization and a Safe AI Workflow — Verifying an optimisation keeps the same result
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

WITH Before_ AS (
    SELECT o.OrderID, (SELECT COUNT(*) FROM Orders AS x WHERE x.CustomerID = o.CustomerID) AS c
    FROM Orders AS o
),
After_ AS (
    SELECT OrderID, COUNT(*) OVER (PARTITION BY CustomerID) AS c
    FROM Orders
)
SELECT 'only before' AS Diff, * FROM (SELECT * FROM Before_ EXCEPT SELECT * FROM After_) AS a
UNION ALL
SELECT 'only after', * FROM (SELECT * FROM After_ EXCEPT SELECT * FROM Before_) AS b;
-- 0 rows = the rewrite is safe on this data
