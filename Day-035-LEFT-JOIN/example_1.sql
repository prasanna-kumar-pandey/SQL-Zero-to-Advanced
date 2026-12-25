-- Day 035 · LEFT JOIN — All customers, with orders when they have them
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT c.CustomerID, c.FirstName, o.OrderID, o.Sales
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID;
