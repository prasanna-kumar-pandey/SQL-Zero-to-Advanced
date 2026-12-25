-- Day 063 · Window Clauses: PARTITION BY, ORDER BY and the Frame — ORDER BY turns a total into a running total
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, OrderDate, Sales,
    SUM(Sales) OVER (ORDER BY OrderDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningTotal,
    SUM(Sales) OVER (ORDER BY OrderDate ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)         AS Last3Orders
FROM Orders
ORDER BY OrderDate;
