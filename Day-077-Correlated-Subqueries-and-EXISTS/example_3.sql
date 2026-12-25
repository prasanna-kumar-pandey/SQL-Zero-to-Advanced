-- Day 077 · Correlated Subqueries and EXISTS — A correlated subquery in SELECT: running count and last order
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    o.OrderID,
    o.CustomerID,
    o.OrderDate,
    (SELECT COUNT(*) FROM Orders AS x
     WHERE x.CustomerID = o.CustomerID AND x.OrderDate <= o.OrderDate) AS OrderNumberOfCustomer,
    (SELECT MAX(x.OrderDate) FROM Orders AS x
     WHERE x.CustomerID = o.CustomerID AND x.OrderDate < o.OrderDate)  AS PreviousOrderDate
FROM Orders AS o
ORDER BY o.CustomerID, o.OrderDate;
