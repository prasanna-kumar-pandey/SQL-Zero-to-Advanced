-- Day 026 · Comparison Operators — Equal and not equal
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName, Country FROM Customers WHERE Country = 'Germany';
SELECT OrderID, OrderStatus FROM Orders WHERE OrderStatus <> 'Delivered';
SELECT OrderID, OrderStatus FROM Orders WHERE OrderStatus != 'Delivered';   -- same result
