-- Day 076 · Subqueries in WHERE: IN, ANY and ALL — IN with a subquery
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Customers who bought an Electronics product
SELECT FirstName
FROM Customers
WHERE CustomerID IN (
    SELECT o.CustomerID
    FROM Orders AS o
    JOIN Products AS p ON o.ProductID = p.ProductID
    WHERE p.Category = 'Electronics'
);
