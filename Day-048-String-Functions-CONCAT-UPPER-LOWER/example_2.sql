-- Day 048 · String Functions: CONCAT, UPPER, LOWER — CONCAT vs + with NULLs
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] the + operator on text
SELECT
    FirstName,
    FirstName + ' ' + LastName             AS WithPlus,      -- NULL for Sara
    CONCAT(FirstName, ' ', LastName)       AS WithConcat,    -- 'Sara '
    'Score: ' + CAST(Score AS VARCHAR(10)) AS NumberNeedsCast
FROM Customers;
