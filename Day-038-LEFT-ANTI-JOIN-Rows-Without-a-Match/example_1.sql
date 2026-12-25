-- Day 038 · LEFT ANTI JOIN: Rows Without a Match — Customers who never ordered
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT c.CustomerID, c.FirstName
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;
