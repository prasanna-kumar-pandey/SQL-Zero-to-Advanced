-- Day 012 · DISTINCT: Removing Duplicate Rows — DISTINCT on several columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Unique (Country, City) pairs
SELECT DISTINCT Country, City
FROM Customers
ORDER BY Country, City;

-- Which customer bought which product (each pair once)
SELECT DISTINCT CustomerID, ProductID
FROM Orders
ORDER BY CustomerID;
