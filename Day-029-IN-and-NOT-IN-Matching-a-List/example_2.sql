-- Day 029 · IN and NOT IN: Matching a List — NOT IN
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT OrderID, OrderStatus FROM Orders WHERE OrderStatus NOT IN ('Delivered', 'Cancelled');
SELECT FirstName, Department FROM Employees WHERE Department NOT IN ('Sales', 'IT');
