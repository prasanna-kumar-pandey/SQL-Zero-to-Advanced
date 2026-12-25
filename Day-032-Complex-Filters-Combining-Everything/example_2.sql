-- Day 032 · Complex Filters: Combining Everything — Mixing LIKE, IN and NULL checks
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName, LastName, City, Score
FROM Customers
WHERE (City LIKE '%i%' OR Country IN ('USA', 'UK'))
  AND (Score >= 500 OR Score IS NULL);
