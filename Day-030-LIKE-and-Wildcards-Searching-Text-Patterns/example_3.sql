-- Day 030 · LIKE and Wildcards: Searching Text Patterns — Character sets and ranges
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] bracket wildcards
SELECT FirstName FROM Customers WHERE FirstName LIKE '[AEIOU]%';     -- starts with a vowel
SELECT FirstName FROM Customers WHERE FirstName LIKE '[^AEIOU]%';    -- starts with a consonant
SELECT FirstName FROM Customers WHERE FirstName LIKE '[A-K]%';
