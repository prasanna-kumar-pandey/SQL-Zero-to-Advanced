-- Day 051 · More String Functions: REVERSE, REPLICATE, STRING_AGG, STRING_SPLIT — STRING_AGG: many rows into one text
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    Country,
    COUNT(*)                     AS Customers,
    STRING_AGG(FirstName, ', ')  AS Names
FROM Customers
GROUP BY Country;
