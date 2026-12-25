-- Day 047 · Introduction to SQL Functions — Functions in different clauses
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT UPPER(FirstName) AS NameUpper, LEN(FirstName) AS NameLength
FROM Customers
WHERE LEN(FirstName) > 4
ORDER BY LEN(FirstName) DESC;
