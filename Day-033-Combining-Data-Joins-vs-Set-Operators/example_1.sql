-- Day 033 · Combining Data: Joins vs Set Operators — Without a join the data is in separate tables
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT OrderID, CustomerID, Sales FROM Orders;
SELECT CustomerID, FirstName FROM Customers;
-- We want the customer's name next to each order -> a join
