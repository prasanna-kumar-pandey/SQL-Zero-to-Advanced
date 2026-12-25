-- Day 044 · UNION ALL — Total sales over both tables
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT YEAR(OrderDate) AS SalesYear, SUM(Sales) AS TotalSales, COUNT(*) AS Orders
FROM (
    SELECT OrderDate, Sales FROM Orders
    UNION ALL
    SELECT OrderDate, Sales FROM OrdersArchive
) AS AllOrders
GROUP BY YEAR(OrderDate);
