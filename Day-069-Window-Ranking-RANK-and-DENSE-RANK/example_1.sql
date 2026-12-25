-- Day 069 · Window Ranking: RANK and DENSE_RANK — The three ranking functions side by side
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, Sales,
    ROW_NUMBER() OVER (ORDER BY Sales DESC) AS RowNum,
    RANK()       OVER (ORDER BY Sales DESC) AS RankWithGaps,
    DENSE_RANK() OVER (ORDER BY Sales DESC) AS DenseRank
FROM Orders
ORDER BY Sales DESC;
