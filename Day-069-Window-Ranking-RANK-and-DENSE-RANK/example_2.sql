-- Day 069 · Window Ranking: RANK and DENSE_RANK — Ranking inside groups
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    ProductName, Category, Price,
    RANK() OVER (PARTITION BY Category ORDER BY Price DESC) AS RankInCategory
FROM Products
ORDER BY Category, RankInCategory;
