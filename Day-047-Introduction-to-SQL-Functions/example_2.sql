-- Day 047 · Introduction to SQL Functions — Nesting functions
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName,
    LEFT(FirstName, 3)                 AS First3,
    UPPER(LEFT(FirstName, 3))          AS First3Upper,
    LOWER(REVERSE(FirstName))          AS ReversedLower
FROM Customers;
