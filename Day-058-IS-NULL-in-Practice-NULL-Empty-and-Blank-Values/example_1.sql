-- Day 058 · IS NULL in Practice: NULL, Empty and Blank Values — Missing-value profile of a table
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    COUNT(*)                          AS TotalRows,
    COUNT(*) - COUNT(LastName)        AS MissingLastName,
    COUNT(*) - COUNT(City)            AS MissingCity,
    COUNT(*) - COUNT(Score)           AS MissingScore,
    CAST(100.0 * (COUNT(*) - COUNT(Score)) / COUNT(*) AS DECIMAL(5, 1)) AS PctMissingScore
FROM Customers;
