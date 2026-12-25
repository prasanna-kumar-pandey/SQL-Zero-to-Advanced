-- Day 058 · IS NULL in Practice: NULL, Empty and Blank Values — Rows with any missing value
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT *
FROM Customers
WHERE LastName IS NULL OR Score IS NULL;

SELECT OrderID, OrderStatus,
       CASE WHEN ShipDate IS NULL THEN 'not shipped' ELSE 'shipped' END AS ShipState
FROM Orders;
