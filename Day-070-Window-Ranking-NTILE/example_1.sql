-- Day 070 · Window Ranking: NTILE — Splitting orders into buckets
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, Sales,
    NTILE(2) OVER (ORDER BY Sales DESC) AS Half,
    NTILE(3) OVER (ORDER BY Sales DESC) AS Third,
    NTILE(4) OVER (ORDER BY Sales DESC) AS Quarter
FROM Orders;
