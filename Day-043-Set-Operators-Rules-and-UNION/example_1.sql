-- Day 043 · Set Operators Rules and UNION — All people in the database (no duplicates)
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName, LastName FROM Customers
UNION
SELECT FirstName, LastName FROM Employees
ORDER BY FirstName;
