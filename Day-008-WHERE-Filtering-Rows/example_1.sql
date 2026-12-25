-- Day 008 · WHERE: Filtering Rows — Filter with a number and with text
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Customers with a score above 600
SELECT FirstName, Score
FROM Customers
WHERE Score > 600;

-- Customers from India
SELECT FirstName, City, Country
FROM Customers
WHERE Country = 'India';
