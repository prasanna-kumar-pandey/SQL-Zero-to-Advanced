-- Day 009 · ORDER BY: Sorting the Result — Ascending and descending
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Highest score first
SELECT FirstName, Score
FROM Customers
ORDER BY Score DESC;

-- Cheapest product first (ASC is the default)
SELECT ProductName, Price
FROM Products
ORDER BY Price;
