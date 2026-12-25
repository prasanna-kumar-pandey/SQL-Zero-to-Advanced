-- Day 027 · Logical Operators: AND, OR, NOT — Parentheses change the answer
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Without parentheses: every Indian, plus Americans above 800
SELECT FirstName, Country, Score FROM Customers
WHERE Country = 'India' OR Country = 'USA' AND Score > 800;

-- With parentheses: Indians or Americans, and above 800
SELECT FirstName, Country, Score FROM Customers
WHERE (Country = 'India' OR Country = 'USA') AND Score > 800;
