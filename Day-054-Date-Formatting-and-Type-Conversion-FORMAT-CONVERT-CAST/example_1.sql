-- Day 054 · Date Formatting and Type Conversion: FORMAT, CONVERT, CAST — CAST between types
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    CAST('2025-06-01' AS DATE)          AS TextToDate,
    CAST(55000 AS VARCHAR(10))          AS NumberToText,
    CAST('123' AS INT) + 1              AS TextToNumber,
    CAST(7 AS DECIMAL(10, 2)) / 2       AS DecimalDivision,
    CAST(CreatedAt AS DATE)             AS JustTheDate
FROM Orders
WHERE OrderID = 1001;
