-- Day 039 · RIGHT ANTI JOIN and FULL ANTI JOIN — Right anti join: orphan orders
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Add an order for a customer that does not exist, then find it
INSERT INTO Orders (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, OrderStatus, Quantity, Sales, CreatedAt)
VALUES (1099, 102, 99, 2, '2025-06-20', 'Pending', 1, 25000, '2025-06-20 10:00:00');

SELECT o.OrderID, o.CustomerID
FROM Customers AS c
RIGHT JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;
