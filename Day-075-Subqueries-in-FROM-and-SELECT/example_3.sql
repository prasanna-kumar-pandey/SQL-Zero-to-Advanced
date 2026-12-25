-- Day 075 · Subqueries in FROM and SELECT — Joining to a pre-aggregated subquery
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    c.FirstName,
    c.Country,
    COALESCE(s.Orders, 0)  AS Orders,
    COALESCE(s.Spent, 0)   AS Spent
FROM Customers AS c
LEFT JOIN (
    SELECT CustomerID, COUNT(*) AS Orders, SUM(Sales) AS Spent
    FROM Orders
    GROUP BY CustomerID
) AS s ON c.CustomerID = s.CustomerID
ORDER BY Spent DESC;
