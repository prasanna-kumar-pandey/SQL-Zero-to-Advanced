-- Day 001 · What is SQL and Why Learn It — A question answered with SQL
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- "Which customers have a score above 700, best first?"
SELECT FirstName, Country, Score
FROM Customers
WHERE Score > 700
ORDER BY Score DESC;
