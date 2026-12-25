-- Day 063 · Window Clauses: PARTITION BY, ORDER BY and the Frame — PARTITION BY one and two columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, CustomerID, OrderStatus, Sales,
    SUM(Sales) OVER (PARTITION BY CustomerID)                AS CustomerTotal,
    SUM(Sales) OVER (PARTITION BY CustomerID, OrderStatus)   AS CustomerStatusTotal
FROM Orders
ORDER BY CustomerID, OrderStatus;
