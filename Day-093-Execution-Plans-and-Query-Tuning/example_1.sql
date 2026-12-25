-- Day 093 · Execution Plans and Query Tuning — SARGable rewrites (same results)
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT OrderID FROM Orders WHERE YEAR(OrderDate) = 2025 AND MONTH(OrderDate) = 4;
SELECT OrderID FROM Orders WHERE OrderDate >= '2025-04-01' AND OrderDate < '2025-05-01';

SELECT FirstName FROM Employees WHERE Salary * 1.1 > 80000;
SELECT FirstName FROM Employees WHERE Salary > 80000 / 1.1;

SELECT FirstName FROM Customers WHERE LEFT(FirstName, 1) = 'K';
SELECT FirstName FROM Customers WHERE FirstName LIKE 'K%';
