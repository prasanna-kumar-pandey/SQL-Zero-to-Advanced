-- Day 009 · ORDER BY: Sorting the Result — Sorting by several columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- By country A-Z, and inside each country by score, best first
SELECT Country, FirstName, Score
FROM Customers
ORDER BY Country ASC, Score DESC;
