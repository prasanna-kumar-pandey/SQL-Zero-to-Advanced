-- Day 002 · What is a Database: Types, Tables, Rows, Columns and Keys — A foreign key links two tables
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Orders.CustomerID points to Customers.CustomerID
-- Here we just look at both tables side by side (joins come on Day 34)
SELECT OrderID, CustomerID, ProductID, Sales
FROM Orders;

SELECT CustomerID, FirstName
FROM Customers;
