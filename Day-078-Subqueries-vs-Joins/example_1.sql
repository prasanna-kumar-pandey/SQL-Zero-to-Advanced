-- Day 078 · Subqueries vs Joins — Filtering: IN vs JOIN (duplicates!)
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Subquery: each customer once
SELECT FirstName FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders);

-- Join: a customer appears once per order -> needs DISTINCT
SELECT DISTINCT c.FirstName
FROM Customers AS c
JOIN Orders AS o ON c.CustomerID = o.CustomerID;
