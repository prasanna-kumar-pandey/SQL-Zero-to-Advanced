-- Day 065 · Window Aggregate Functions: SUM — Percentage of total and of group
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, ProductID, Sales,
    ROUND(100.0 * Sales / SUM(Sales) OVER (), 2)                         AS PctOfAll,
    ROUND(100.0 * Sales / SUM(Sales) OVER (PARTITION BY ProductID), 2)   AS PctOfProduct
FROM Orders
ORDER BY ProductID;
