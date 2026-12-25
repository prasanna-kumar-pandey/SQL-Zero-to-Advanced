-- Day 073 · Window Value Functions: FIRST_VALUE and LAST_VALUE — Lowest and highest sale per product
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, ProductID, Sales,
    FIRST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales)  AS LowestSale,
    LAST_VALUE(Sales)  OVER (PARTITION BY ProductID ORDER BY Sales
                             ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS HighestSale,
    FIRST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales DESC) AS HighestSaleTrick
FROM Orders
ORDER BY ProductID, Sales;
