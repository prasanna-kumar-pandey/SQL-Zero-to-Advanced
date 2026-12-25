-- Day 027 · Logical Operators: AND, OR, NOT — AND and OR
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Indian customers with a score above 600
SELECT FirstName, Country, Score
FROM Customers
WHERE Country = 'India' AND Score > 600;

-- Customers from the USA or the UK
SELECT FirstName, Country
FROM Customers
WHERE Country = 'USA' OR Country = 'UK';
