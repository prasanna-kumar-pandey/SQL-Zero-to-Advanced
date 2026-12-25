-- Day 057 · NULLIF: Turning Values into NULL — Percent change without dividing by zero
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    p.ProductName,
    a.Sales                                                   AS Sales2024,
    o.Sales                                                   AS Sales2025,
    ROUND(100.0 * (o.Sales - a.Sales) / NULLIF(a.Sales, 0), 1) AS ChangePct
FROM Products AS p
LEFT JOIN (SELECT ProductID, SUM(Sales) AS Sales FROM OrdersArchive GROUP BY ProductID) AS a ON p.ProductID = a.ProductID
LEFT JOIN (SELECT ProductID, SUM(Sales) AS Sales FROM Orders GROUP BY ProductID) AS o ON p.ProductID = o.ProductID;
