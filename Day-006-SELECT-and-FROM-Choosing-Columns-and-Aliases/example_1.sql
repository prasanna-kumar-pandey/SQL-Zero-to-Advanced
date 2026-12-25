-- Day 006 · SELECT and FROM: Choosing Columns and Aliases — All columns vs chosen columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Everything
SELECT *
FROM Customers;

-- Only the columns we need, in our own order
SELECT Country, FirstName, Score
FROM Customers;
