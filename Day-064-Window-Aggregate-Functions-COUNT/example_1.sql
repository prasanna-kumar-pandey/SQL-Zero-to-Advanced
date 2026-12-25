-- Day 064 · Window Aggregate Functions: COUNT — Counts next to every row
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, CustomerID,
    COUNT(*) OVER ()                         AS TotalOrders,
    COUNT(*) OVER (PARTITION BY CustomerID)  AS OrdersOfCustomer
FROM Orders
ORDER BY CustomerID;
