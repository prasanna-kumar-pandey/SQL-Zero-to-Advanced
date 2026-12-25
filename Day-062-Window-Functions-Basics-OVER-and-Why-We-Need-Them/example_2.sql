-- Day 062 · Window Functions Basics: OVER and Why We Need Them — OVER () for the grand total and percentage
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID,
    Sales,
    SUM(Sales) OVER ()                                          AS GrandTotal,
    ROUND(100.0 * Sales / SUM(Sales) OVER (), 2)                AS PctOfTotal
FROM Orders
ORDER BY PctOfTotal DESC;
