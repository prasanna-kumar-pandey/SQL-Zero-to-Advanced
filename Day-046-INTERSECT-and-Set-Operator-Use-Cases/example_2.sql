-- Day 046 · INTERSECT and Set Operator Use Cases — Names that are both customer and employee names
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName FROM Customers
INTERSECT
SELECT FirstName FROM Employees;     -- none in ShopDB

SELECT City FROM Customers
INTERSECT
SELECT ShipCity FROM Orders;
