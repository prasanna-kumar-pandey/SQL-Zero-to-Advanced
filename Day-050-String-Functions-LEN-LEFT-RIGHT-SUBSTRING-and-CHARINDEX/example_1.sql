-- Day 050 · String Functions: LEN, LEFT, RIGHT, SUBSTRING and CHARINDEX — Length and first/last letters
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName,
    LEN(FirstName)      AS Letters,
    LEFT(FirstName, 2)  AS First2,
    RIGHT(FirstName, 2) AS Last2,
    SUBSTRING(FirstName, 2, LEN(FirstName))  AS WithoutFirstLetter
FROM Customers;
