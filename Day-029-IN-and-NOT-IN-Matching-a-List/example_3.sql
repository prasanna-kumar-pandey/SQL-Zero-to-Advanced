-- Day 029 · IN and NOT IN: Matching a List — IN with a subquery and the NULL trap
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Customers who placed at least one order
SELECT FirstName FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders);

-- NOT IN with a NULL in the list returns nothing!
SELECT FirstName FROM Employees WHERE EmployeeID NOT IN (2, 3, NULL);
-- Fix: keep NULLs out of the list
SELECT FirstName FROM Employees
WHERE EmployeeID NOT IN (SELECT ManagerID FROM Employees WHERE ManagerID IS NOT NULL);   -- non-managers
