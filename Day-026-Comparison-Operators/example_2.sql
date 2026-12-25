-- Day 026 · Comparison Operators — Greater and less than with numbers, text and dates
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT ProductName, Price FROM Products WHERE Price >= 12000;
SELECT FirstName FROM Customers WHERE FirstName < 'L' ORDER BY FirstName;   -- names A..K
SELECT OrderID, OrderDate FROM Orders WHERE OrderDate < '2025-02-01';
