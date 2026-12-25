-- Day 064 · Window Aggregate Functions: COUNT — Missing values per group and running count
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT DISTINCT
    Country,
    COUNT(*) OVER (PARTITION BY Country)      AS Customers,
    COUNT(Score) OVER (PARTITION BY Country)  AS WithScore
FROM Customers;

SELECT OrderID, OrderDate,
       COUNT(*) OVER (ORDER BY OrderDate ROWS UNBOUNDED PRECEDING) AS OrdersSoFar
FROM Orders;
