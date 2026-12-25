-- Day 095 · SQL Performance Tips (Part 1): Fetching and Filtering Data — Aggregate before joining
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Join first, then aggregate (more rows flow through the join)
SELECT c.Country, SUM(o.Sales) AS Sales
FROM Orders AS o JOIN Customers AS c ON o.CustomerID = c.CustomerID
GROUP BY c.Country;

-- Aggregate first, then join the small result
WITH CustomerSales AS (
    SELECT CustomerID, SUM(Sales) AS Sales FROM Orders GROUP BY CustomerID
)
SELECT c.Country, SUM(s.Sales) AS Sales
FROM CustomerSales AS s JOIN Customers AS c ON s.CustomerID = c.CustomerID
GROUP BY c.Country;
