-- Day 035 · LEFT JOIN — ON vs WHERE for conditions on the right table
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- WHERE: only customers with delivered orders remain (acts like INNER JOIN)
SELECT c.FirstName, o.OrderID
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus = 'Delivered';

-- ON: every customer stays; delivered orders shown where they exist
SELECT c.FirstName, o.OrderID
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID AND o.OrderStatus = 'Delivered'
ORDER BY c.FirstName;
