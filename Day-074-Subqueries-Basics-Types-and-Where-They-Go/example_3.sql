-- Day 074 · Subqueries Basics: Types and Where They Go — A subquery must return one value where one value is expected
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Works: one value
SELECT OrderID FROM Orders WHERE CustomerID = (SELECT CustomerID FROM Customers WHERE FirstName = 'Kavya');
-- Would fail if the subquery returned several rows ("Subquery returned more than 1 value"):
--   WHERE CustomerID = (SELECT CustomerID FROM Customers WHERE Country = 'India')
-- Use IN for a list:
SELECT OrderID, CustomerID FROM Orders
WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'India');
