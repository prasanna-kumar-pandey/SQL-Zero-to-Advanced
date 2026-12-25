-- Day 047 · Introduction to SQL Functions — Single-row vs multi-row functions
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName, LEN(FirstName) AS Letters FROM Customers;     -- one result per row
SELECT SUM(LEN(FirstName)) AS TotalLetters FROM Customers;     -- one result for all rows
