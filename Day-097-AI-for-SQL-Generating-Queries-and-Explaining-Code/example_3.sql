-- Day 097 · AI for SQL: Generating Queries and Explaining Code — Checking an AI answer: a wrong join it might produce
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Question: "all customers with their number of orders, including customers with none"
-- A typical WRONG answer (INNER JOIN drops Lukas, who has no orders):
SELECT c.FirstName, COUNT(*) AS Orders
FROM Customers AS c JOIN Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.FirstName;
-- Correct (LEFT JOIN and COUNT of a column from Orders):
SELECT c.FirstName, COUNT(o.OrderID) AS Orders
FROM Customers AS c LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.FirstName;
-- How to catch it: count the result rows (9 vs 10 customers) and check one customer by hand.
