-- Day 006 · SELECT and FROM: Choosing Columns and Aliases — Column aliases and table aliases
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName AS Name,
    Country   AS [Customer Country],     -- brackets because of the space
    Score     AS Points
FROM Customers;

SELECT
    c.CustomerID,
    c.FirstName
FROM Customers AS c;                     -- c is a short name for Customers
