-- Day 002 · What is a Database: Types, Tables, Rows, Columns and Keys — NULL means "no value"
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Sara has no LastName, Rahul and Lukas have no Score: those cells are NULL
SELECT CustomerID, FirstName, LastName, Score
FROM Customers;
