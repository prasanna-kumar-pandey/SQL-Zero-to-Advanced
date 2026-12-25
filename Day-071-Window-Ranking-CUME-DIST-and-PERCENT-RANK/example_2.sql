-- Day 071 · Window Ranking: CUME_DIST and PERCENT_RANK — Top 40 % of products by price
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT ProductName, Price, CumeDist
FROM (
    SELECT ProductName, Price, CUME_DIST() OVER (ORDER BY Price DESC) AS CumeDist
    FROM Products
) AS t
WHERE CumeDist <= 0.4;
