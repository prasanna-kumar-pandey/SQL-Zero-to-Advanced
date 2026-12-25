-- Day 035 · LEFT JOIN — Counting with a LEFT JOIN (zeros included)
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Orders per customer, including customers with 0 orders
SELECT c.FirstName, COUNT(o.OrderID) AS Orders, COALESCE(SUM(o.Sales), 0) AS TotalSales
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName
ORDER BY Orders DESC;
