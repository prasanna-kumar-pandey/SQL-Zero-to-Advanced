-- Day 030 · LIKE and Wildcards: Searching Text Patterns — Single-character wildcard and exact length
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName FROM Customers WHERE FirstName LIKE '_a%';      -- second letter a
SELECT FirstName FROM Customers WHERE FirstName LIKE '____';     -- exactly 4 letters
SELECT City FROM Customers WHERE City NOT LIKE '%i%';
