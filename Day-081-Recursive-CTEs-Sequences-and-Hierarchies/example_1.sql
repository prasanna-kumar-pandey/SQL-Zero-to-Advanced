-- Day 081 · Recursive CTEs: Sequences and Hierarchies — A sequence of numbers and of dates
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

WITH Numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM Numbers WHERE n < 10
)
SELECT n, n * n AS Square FROM Numbers;

WITH Days AS (
    SELECT CAST('2025-06-01' AS DATE) AS d
    UNION ALL
    SELECT DATEADD(day, 1, d) FROM Days WHERE d < '2025-06-07'
)
SELECT d, DATENAME(weekday, d) AS DayName FROM Days;
