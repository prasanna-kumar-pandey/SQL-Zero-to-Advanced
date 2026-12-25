-- Day 037 · FULL JOIN — All customers and all orders
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT c.CustomerID AS CustID, c.FirstName, o.OrderID, o.CustomerID AS OrderCustID
FROM Customers AS c
FULL JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID;
