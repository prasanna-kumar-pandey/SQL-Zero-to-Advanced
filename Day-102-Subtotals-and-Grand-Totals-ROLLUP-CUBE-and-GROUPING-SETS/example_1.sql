-- Day 102 · Subtotals and Grand Totals: ROLLUP, CUBE and GROUPING SETS — ROLLUP: sales by country and category with subtotals and a grand total
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    CASE WHEN GROUPING(c.Country)  = 1 THEN 'ALL COUNTRIES'  ELSE c.Country  END AS Country,
    CASE WHEN GROUPING(p.Category) = 1 THEN 'All categories' ELSE p.Category END AS Category,
    SUM(o.Sales)  AS TotalSales,
    COUNT(*)      AS Orders,
    GROUPING_ID(c.Country, p.Category) AS LevelId      -- 0 = detail, 1 = country subtotal, 3 = grand total
FROM Orders AS o
JOIN Customers AS c ON o.CustomerID = c.CustomerID
JOIN Products  AS p ON o.ProductID = p.ProductID
GROUP BY ROLLUP(c.Country, p.Category)
ORDER BY GROUPING(c.Country), c.Country, GROUPING(p.Category), p.Category;
