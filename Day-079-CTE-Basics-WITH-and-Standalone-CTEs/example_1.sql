-- Day 079 · CTE Basics: WITH and Standalone CTEs — A first CTE
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

WITH CustomerTotals AS (
    SELECT CustomerID, COUNT(*) AS Orders, SUM(Sales) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
)
SELECT c.FirstName, c.Country, t.Orders, t.TotalSpent
FROM Customers AS c
JOIN CustomerTotals AS t ON c.CustomerID = t.CustomerID
ORDER BY t.TotalSpent DESC;
