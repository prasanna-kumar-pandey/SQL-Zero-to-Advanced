-- Day 059 · CASE Statement: Conditional Logic — Categorising into buckets
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName,
    Score,
    CASE
        WHEN Score >= 800 THEN 'Gold'
        WHEN Score >= 500 THEN 'Silver'
        WHEN Score IS NOT NULL THEN 'Bronze'
        ELSE 'No score'
    END AS Tier
FROM Customers
ORDER BY Score DESC;
