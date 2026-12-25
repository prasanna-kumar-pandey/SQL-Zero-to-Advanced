-- Day 041 · SELF JOIN: A Table Joined to Itself — Pairs of customers from the same country
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT a.FirstName AS Customer1, b.FirstName AS Customer2, a.Country
FROM Customers AS a
JOIN Customers AS b
    ON a.Country = b.Country
   AND a.CustomerID < b.CustomerID        -- each pair once, no self-pairs
ORDER BY a.Country;
