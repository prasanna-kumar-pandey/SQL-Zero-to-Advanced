-- Day 084 · CTAS and Temporary Tables — CTAS with SELECT INTO
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Report_CategorySales;
SELECT p.Category, COUNT(*) AS Orders, SUM(o.Sales) AS Sales
INTO Report_CategorySales
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
GROUP BY p.Category;

SELECT * FROM Report_CategorySales ORDER BY Sales DESC;
DROP TABLE Report_CategorySales;
