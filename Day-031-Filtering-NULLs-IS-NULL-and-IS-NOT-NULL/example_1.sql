-- Day 031 · Filtering NULLs: IS NULL and IS NOT NULL — Find missing values
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName, LastName FROM Customers WHERE LastName IS NULL;
SELECT FirstName, Score FROM Customers WHERE Score IS NULL;
SELECT OrderID, OrderStatus FROM Orders WHERE ShipDate IS NULL;
