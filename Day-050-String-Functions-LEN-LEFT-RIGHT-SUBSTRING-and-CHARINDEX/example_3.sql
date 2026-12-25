-- Day 050 · String Functions: LEN, LEFT, RIGHT, SUBSTRING and CHARINDEX — Masking and codes
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    CONCAT(LEFT('9876543210', 2), 'XXXXXX', RIGHT('9876543210', 2)) AS MaskedPhone,
    CONCAT(UPPER(LEFT(p.Category, 3)), '-', p.ProductID)             AS ProductCode,
    SUBSTRING(CAST(o.OrderDate AS VARCHAR(10)), 1, 7)                AS YearMonthText
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID;      -- ProductID exists in both: use the alias
