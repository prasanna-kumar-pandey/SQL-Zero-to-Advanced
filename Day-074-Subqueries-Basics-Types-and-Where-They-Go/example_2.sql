-- Day 074 · Subqueries Basics: Types and Where They Go — Above-average customers
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName, Score,
       (SELECT AVG(Score) FROM Customers) AS AvgScore
FROM Customers
WHERE Score > (SELECT AVG(Score) FROM Customers)
ORDER BY Score DESC;
