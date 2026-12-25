-- Day 070 · Window Ranking: NTILE — Customer segments by total spending
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    CustomerID, TotalSpent,
    CASE NTILE(3) OVER (ORDER BY TotalSpent DESC)
        WHEN 1 THEN 'High value'
        WHEN 2 THEN 'Medium value'
        ELSE 'Low value'
    END AS Segment
FROM (
    SELECT CustomerID, SUM(Sales) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
) AS s;
