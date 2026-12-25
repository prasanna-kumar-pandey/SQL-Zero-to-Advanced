-- Day 051 · More String Functions: REVERSE, REPLICATE, STRING_AGG, STRING_SPLIT — REVERSE, REPLICATE and padding
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName,
    REVERSE(FirstName)                         AS Reversed,
    REPLICATE('*', LEN(FirstName))             AS Stars,
    RIGHT(CONCAT('00000', CustomerID), 5)      AS PaddedID
FROM Customers;
