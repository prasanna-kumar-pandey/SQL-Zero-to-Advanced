-- Day 061 · Aggregate Functions: COUNT, SUM, AVG, MIN, MAX — Aggregates per group with conditions
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    c.Country,
    COUNT(o.OrderID)             AS Orders,
    SUM(o.Sales)                 AS TotalSales,
    AVG(o.Sales * 1.0)           AS AvgOrderValue,
    MAX(o.OrderDate)             AS LatestOrder
FROM Customers AS c
JOIN Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.Country
HAVING SUM(o.Sales) > 50000
ORDER BY TotalSales DESC;
