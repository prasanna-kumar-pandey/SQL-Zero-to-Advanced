-- Day 045 · EXCEPT — Customers who never placed an order
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT CustomerID FROM Customers
EXCEPT
SELECT CustomerID FROM Orders;
