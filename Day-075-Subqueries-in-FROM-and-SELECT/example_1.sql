-- Day 075 · Subqueries in FROM and SELECT — Two-step aggregation
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Average spending per customer (first total per customer, then the average of those)
SELECT AVG(TotalSpent * 1.0) AS AvgCustomerSpending, MAX(TotalSpent) AS TopCustomerSpending
FROM (
    SELECT CustomerID, SUM(Sales) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
) AS CustomerTotals;
