-- Day 021 · INSERT ... SELECT and SELECT INTO: Copying Data — A summary table built with SELECT INTO
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    ProductID,
    COUNT(*)    AS Orders,
    SUM(Sales)  AS TotalSales
INTO Demo_ProductSummary
FROM Orders
GROUP BY ProductID;

SELECT * FROM Demo_ProductSummary ORDER BY TotalSales DESC;
DROP TABLE Demo_ProductSummary;
