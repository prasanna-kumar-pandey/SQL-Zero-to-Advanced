-- Day 009 · ORDER BY: Sorting the Result — Sorting by an alias and by a hidden column
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT ProductName, Price * 1.18 AS PriceWithGST
FROM Products
ORDER BY PriceWithGST DESC;          -- the alias can be used in ORDER BY

SELECT FirstName, LastName
FROM Employees
ORDER BY Salary DESC;                -- Salary is not shown but still used for sorting
