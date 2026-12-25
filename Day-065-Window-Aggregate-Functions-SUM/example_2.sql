-- Day 065 · Window Aggregate Functions: SUM — Running totals overall and per customer
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, CustomerID, OrderDate, Sales,
    SUM(Sales) OVER (ORDER BY OrderDate ROWS UNBOUNDED PRECEDING)                          AS RunningAll,
    SUM(Sales) OVER (PARTITION BY CustomerID ORDER BY OrderDate ROWS UNBOUNDED PRECEDING)  AS RunningCustomer
FROM Orders
ORDER BY CustomerID, OrderDate;
