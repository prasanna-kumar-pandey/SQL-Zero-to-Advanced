-- Day 028 · BETWEEN: Ranges — Numeric ranges
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT ProductName, Price FROM Products WHERE Price BETWEEN 2000 AND 10000;
SELECT FirstName, Salary FROM Employees WHERE Salary NOT BETWEEN 60000 AND 90000;
