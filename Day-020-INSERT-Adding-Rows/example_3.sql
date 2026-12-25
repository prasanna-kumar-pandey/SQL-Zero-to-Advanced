-- Day 020 · INSERT: Adding Rows — Add a new customer and a new order to ShopDB
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

INSERT INTO Customers (CustomerID, FirstName, LastName, City, Country, Score, JoinDate)
VALUES (11, 'Ishaan', 'Kumar', 'Kurukshetra', 'India', 670, '2025-07-01');

INSERT INTO Orders (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, ShipDate, OrderStatus, ShipCity, Quantity, Sales, CreatedAt)
VALUES (1017, 104, 11, 3, '2025-07-02', NULL, 'Pending', 'Kurukshetra', 2, 2400, '2025-07-02 11:00:00');

SELECT * FROM Customers WHERE CustomerID = 11;
SELECT * FROM Orders WHERE OrderID = 1017;
-- (Re-run datasets/ShopDB_sqlserver.sql to get the original data back)
