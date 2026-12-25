-- Day 080 · Multiple and Nested CTEs (Non-Recursive) — Comparing each category with the overall average
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

WITH
CategorySales AS (
    SELECT p.Category, SUM(o.Sales) AS Sales
    FROM Orders AS o JOIN Products AS p ON o.ProductID = p.ProductID
    GROUP BY p.Category
),
Overall AS (
    SELECT AVG(Sales * 1.0) AS AvgCategorySales FROM CategorySales
)
SELECT c.Category, c.Sales, o.AvgCategorySales,
       CASE WHEN c.Sales > o.AvgCategorySales THEN 'above average' ELSE 'below average' END AS Verdict
FROM CategorySales AS c
CROSS JOIN Overall AS o;
