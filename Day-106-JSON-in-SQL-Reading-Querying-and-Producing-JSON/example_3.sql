-- Day 106 · JSON in SQL: Reading, Querying and Producing JSON — FOR JSON: turning query results into JSON
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
USE ShopDB;
GO
-- A flat array of objects
SELECT CustomerID AS id, FirstName AS name, Country AS country
FROM Customers
WHERE Country = 'India'
FOR JSON PATH;

-- Nested objects with dotted aliases, and a nested array with a subquery
SELECT c.CustomerID         AS [id],
       c.FirstName          AS [name],
       c.City               AS [address.city],
       c.Country            AS [address.country],
       (SELECT o.OrderID AS order_id, o.Sales AS sales
        FROM Orders AS o WHERE o.CustomerID = c.CustomerID
        FOR JSON PATH)      AS [orders]
FROM Customers AS c
WHERE c.CustomerID IN (1, 2)
FOR JSON PATH, ROOT('customers');
