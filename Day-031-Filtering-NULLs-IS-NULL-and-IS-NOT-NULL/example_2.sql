-- Day 031 · Filtering NULLs: IS NULL and IS NOT NULL — The wrong way returns nothing
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName FROM Customers WHERE Score = NULL;        -- 0 rows, always
SELECT FirstName FROM Customers WHERE Score IS NULL;       -- correct
SELECT FirstName FROM Customers WHERE Score IS NOT NULL;   -- the other 8
