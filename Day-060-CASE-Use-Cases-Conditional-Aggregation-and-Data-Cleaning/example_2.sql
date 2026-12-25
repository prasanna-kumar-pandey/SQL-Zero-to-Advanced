-- Day 060 · CASE Use Cases: Conditional Aggregation and Data Cleaning — Sales per category as columns, per month as rows
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    MONTH(o.OrderDate) AS MonthNo,
    SUM(CASE WHEN p.Category = 'Electronics' THEN o.Sales ELSE 0 END) AS Electronics,
    SUM(CASE WHEN p.Category = 'Accessories' THEN o.Sales ELSE 0 END) AS Accessories,
    SUM(CASE WHEN p.Category = 'Furniture'   THEN o.Sales ELSE 0 END) AS Furniture
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
GROUP BY MONTH(o.OrderDate)
ORDER BY MonthNo;
