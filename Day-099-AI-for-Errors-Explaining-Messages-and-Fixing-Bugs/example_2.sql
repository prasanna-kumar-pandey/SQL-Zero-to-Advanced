-- Day 099 · AI for Errors: Explaining Messages and Fixing Bugs — Fixing "Subquery returned more than 1 value" and divide by zero
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Broken: WHERE CustomerID = (SELECT CustomerID FROM Customers WHERE Country = 'USA')
SELECT OrderID, CustomerID
FROM Orders
WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'USA');

-- Broken: Sales / (Quantity - 1) fails when Quantity = 1
SELECT OrderID, Sales / NULLIF(Quantity - 1, 0) AS PerExtraUnit
FROM Orders;
