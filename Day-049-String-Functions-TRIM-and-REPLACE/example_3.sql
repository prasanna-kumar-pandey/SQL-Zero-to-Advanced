-- Day 049 · String Functions: TRIM and REPLACE — REPLACE for cleaning and formatting
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    REPLACE('98765-43210', '-', '')                 AS PhoneDigits,
    REPLACE('report.txt', '.txt', '.csv')           AS NewFileName,
    REPLACE(REPLACE('(011) 2345-6789', '(', ''), ')', '') AS NoBrackets,
    REPLACE(ProductName, ' ', '_')                  AS Slug
FROM Products;
