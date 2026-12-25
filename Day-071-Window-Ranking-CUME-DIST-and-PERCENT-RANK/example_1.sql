-- Day 071 · Window Ranking: CUME_DIST and PERCENT_RANK — CUME_DIST and PERCENT_RANK side by side
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    ProductName, Price,
    ROUND(CUME_DIST()    OVER (ORDER BY Price), 3) AS CumeDist,
    ROUND(PERCENT_RANK() OVER (ORDER BY Price), 3) AS PctRank
FROM Products
ORDER BY Price;
