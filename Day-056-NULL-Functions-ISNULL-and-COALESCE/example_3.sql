-- Day 056 · NULL Functions: ISNULL and COALESCE — NULLs change averages and sort order
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    AVG(Score)                  AS AvgIgnoringNulls,
    AVG(COALESCE(Score, 0))     AS AvgNullAsZero
FROM Customers;

-- Customers by score with the NULL scores at the END
SELECT FirstName, Score
FROM Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score;
