-- Day 066 · Window Aggregate Functions: AVG — Average order value per customer, and NULLs as zero
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, CustomerID, Sales,
    AVG(Sales * 1.0) OVER (PARTITION BY CustomerID) AS CustomerAvgOrder
FROM Orders
ORDER BY CustomerID;

SELECT FirstName, Score,
       AVG(Score * 1.0) OVER ()               AS AvgIgnoringNull,
       AVG(COALESCE(Score, 0) * 1.0) OVER ()  AS AvgNullAsZero
FROM Customers;
