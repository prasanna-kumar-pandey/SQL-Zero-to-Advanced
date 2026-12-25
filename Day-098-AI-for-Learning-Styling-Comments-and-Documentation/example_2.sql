-- Day 098 · AI for Learning, Styling, Comments and Documentation — Proving that the restyled query has the same logic
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT c.country, COUNT(o.orderid) AS n, SUM(o.sales) AS s FROM customers c LEFT JOIN orders o ON c.customerid = o.customerid WHERE c.score > 500 GROUP BY c.country
EXCEPT
SELECT c.Country, COUNT(o.OrderID), SUM(o.Sales) FROM Customers AS c LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID WHERE c.Score > 500 GROUP BY c.Country;
-- No rows returned (and none for the reverse EXCEPT) = same result
