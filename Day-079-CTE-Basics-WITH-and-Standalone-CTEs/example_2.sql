-- Day 079 · CTE Basics: WITH and Standalone CTEs — Using a CTE twice
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

WITH ProductSales AS (
    SELECT ProductID, SUM(Sales) AS Sales
    FROM Orders
    GROUP BY ProductID
)
SELECT p.ProductName, s.Sales,
       ROUND(100.0 * s.Sales / (SELECT SUM(Sales) FROM ProductSales), 1) AS PctOfTotal
FROM ProductSales AS s
JOIN Products AS p ON p.ProductID = s.ProductID
WHERE s.Sales > (SELECT AVG(Sales) FROM ProductSales)
ORDER BY s.Sales DESC;
