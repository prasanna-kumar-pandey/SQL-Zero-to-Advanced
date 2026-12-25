-- Day 048 · String Functions: CONCAT, UPPER, LOWER — Building full names and labels
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName,
    LastName,
    CONCAT(FirstName, ' ', LastName)            AS FullName,
    CONCAT(FirstName, ' (', Country, ')')       AS Label,
    CONCAT_WS(', ', City, Country)              AS Location
FROM Customers;
