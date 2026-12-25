-- Day 063 · Window Clauses: PARTITION BY, ORDER BY and the Frame — ROWS vs the default RANGE frame
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Three orders have the same Sales (55,000) and two have 25,000: ties in the ORDER BY column
SELECT
    OrderID, Sales,
    SUM(Sales) OVER (ORDER BY Sales)                                            AS DefaultRange,
    SUM(Sales) OVER (ORDER BY Sales ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RowsFrame
FROM Orders
ORDER BY Sales;
-- Rows with equal Sales get the same DefaultRange value
