-- Day 095 · SQL Performance Tips (Part 1): Fetching and Filtering Data — IN instead of many ORs, EXISTS for existence
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName FROM Customers WHERE Country = 'India' OR Country = 'USA' OR Country = 'UK';
SELECT FirstName FROM Customers WHERE Country IN ('India', 'USA', 'UK');

SELECT c.FirstName
FROM Customers AS c
WHERE EXISTS (SELECT 1 FROM Orders AS o WHERE o.CustomerID = c.CustomerID AND o.Sales > 40000);
