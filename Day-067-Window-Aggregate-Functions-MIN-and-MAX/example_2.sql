-- Day 067 · Window Aggregate Functions: MIN and MAX — Rows that are the maximum of their group
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT *
FROM (
    SELECT OrderID, CustomerID, Sales,
           MAX(Sales) OVER (PARTITION BY CustomerID) AS CustomerMax
    FROM Orders
) AS t
WHERE Sales = CustomerMax
ORDER BY CustomerID;
