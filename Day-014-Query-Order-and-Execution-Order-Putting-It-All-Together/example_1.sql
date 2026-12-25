-- Day 014 · Query Order and Execution Order: Putting It All Together — One query with every clause
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Top 3 countries by average score, using only customers who joined before 2024,
-- and only countries with at least 2 such customers
SELECT TOP 3
    Country,
    COUNT(*)    AS Customers,
    AVG(Score)  AS AvgScore
FROM Customers
WHERE JoinDate < '2024-01-01'
GROUP BY Country
HAVING COUNT(*) >= 2
ORDER BY AvgScore DESC;
