-- Day 008 · WHERE: Filtering Rows — Filter with a date
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Orders placed from 1 April 2025 onwards
SELECT OrderID, OrderDate, Sales
FROM Orders
WHERE OrderDate >= '2025-04-01';
