-- Day 030 · LIKE and Wildcards: Searching Text Patterns — Starts with, ends with, contains
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName FROM Customers WHERE FirstName LIKE 'K%';       -- Kavya
SELECT FirstName FROM Customers WHERE FirstName LIKE '%a';       -- names ending in a
SELECT ProductName FROM Products WHERE ProductName LIKE '%Smart%';
