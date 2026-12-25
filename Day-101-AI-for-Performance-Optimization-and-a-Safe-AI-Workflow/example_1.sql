-- Day 101 · AI for Performance Optimization and a Safe AI Workflow — A slow pattern and the AI-suggested rewrite
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Slow pattern: function on the column and a correlated subquery per row
SELECT o.OrderID, o.Sales,
       (SELECT COUNT(*) FROM Orders AS x WHERE x.CustomerID = o.CustomerID) AS CustomerOrders
FROM Orders AS o
WHERE YEAR(o.OrderDate) = 2025;

-- Suggested rewrite: SARGable date range + one window function
SELECT OrderID, Sales,
       COUNT(*) OVER (PARTITION BY CustomerID) AS CustomerOrders
FROM Orders
WHERE OrderDate >= '2025-01-01' AND OrderDate < '2026-01-01';
-- (Careful: identical here only because all orders are from 2025. Verify such assumptions!)
