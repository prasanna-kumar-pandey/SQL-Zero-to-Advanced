-- Day 029 · IN and NOT IN: Matching a List — IN with text and numbers
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName, Country FROM Customers WHERE Country IN ('USA', 'UK', 'Germany');
SELECT OrderID, ProductID FROM Orders WHERE ProductID IN (101, 108);
