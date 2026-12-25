-- Day 034 · INNER JOIN — Join then aggregate
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Total sales per category
SELECT p.Category, COUNT(*) AS Orders, SUM(o.Sales) AS TotalSales
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
GROUP BY p.Category
ORDER BY TotalSales DESC;
