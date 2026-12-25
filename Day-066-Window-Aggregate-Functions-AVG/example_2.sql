-- Day 066 · Window Aggregate Functions: AVG — A 3-order moving average
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, OrderDate, Sales,
    AVG(Sales * 1.0) OVER (ORDER BY OrderDate ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS MovingAvg3
FROM Orders
ORDER BY OrderDate;
