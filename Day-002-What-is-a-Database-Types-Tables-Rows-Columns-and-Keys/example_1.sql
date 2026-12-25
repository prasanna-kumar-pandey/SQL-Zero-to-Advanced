-- Day 002 · What is a Database: Types, Tables, Rows, Columns and Keys — Rows, columns and the primary key
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Each row is one product; ProductID is the primary key (unique for every row)
SELECT ProductID, ProductName, Category, Price
FROM Products;
