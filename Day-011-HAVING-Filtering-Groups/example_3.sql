-- Day 011 · HAVING: Filtering Groups — A typical business question
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Customers who placed at least 2 orders and spent more than 20,000 in total
SELECT CustomerID, COUNT(*) AS Orders, SUM(Sales) AS TotalSpent
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*) >= 2 AND SUM(Sales) > 20000;
