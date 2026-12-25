-- Day 068 · Window Ranking: ROW_NUMBER — Numbering rows
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, Sales,
    ROW_NUMBER() OVER (ORDER BY Sales DESC) AS SalesRank
FROM Orders;
