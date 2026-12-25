-- Day 023 · DELETE: Removing Rows Safely — Delete with a subquery
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Remove the orders of customers from the UK
DELETE FROM Orders
WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'UK');

SELECT DISTINCT CustomerID FROM Orders ORDER BY CustomerID;
