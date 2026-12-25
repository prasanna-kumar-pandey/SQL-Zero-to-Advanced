-- Day 027 · Logical Operators: AND, OR, NOT — NOT and the NULL trap
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName, Score FROM Customers WHERE NOT Score > 500;     -- Rahul and Lukas (NULL) are missing
SELECT FirstName, Score FROM Customers WHERE NOT Score > 500 OR Score IS NULL;   -- now included
SELECT ProductName, Category FROM Products WHERE NOT Category = 'Electronics';
