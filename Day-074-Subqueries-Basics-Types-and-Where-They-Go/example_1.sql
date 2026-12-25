-- Day 074 · Subqueries Basics: Types and Where They Go — A scalar subquery in WHERE (with MAX and MIN)
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- The most expensive product(s)
SELECT ProductName, Price
FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products);

-- Employees earning the minimum salary of the company
SELECT FirstName, Salary
FROM Employees
WHERE Salary = (SELECT MIN(Salary) FROM Employees);
