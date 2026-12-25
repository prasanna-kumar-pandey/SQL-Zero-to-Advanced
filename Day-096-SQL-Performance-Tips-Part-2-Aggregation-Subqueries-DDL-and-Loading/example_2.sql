-- Day 096 · SQL Performance Tips (Part 2): Aggregation, Subqueries, DDL and Loading — A correlated subquery replaced by a window function
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Per-row subquery
SELECT o.OrderID, o.Sales,
       (SELECT AVG(x.Sales) FROM Orders AS x WHERE x.ProductID = o.ProductID) AS ProductAvg
FROM Orders AS o;

-- One pass with a window function
SELECT OrderID, Sales, AVG(Sales) OVER (PARTITION BY ProductID) AS ProductAvg
FROM Orders;
