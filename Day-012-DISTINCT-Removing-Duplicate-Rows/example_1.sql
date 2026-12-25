-- Day 012 · DISTINCT: Removing Duplicate Rows — Unique values of one column
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT DISTINCT Country
FROM Customers;

SELECT DISTINCT OrderStatus
FROM Orders
ORDER BY OrderStatus;
