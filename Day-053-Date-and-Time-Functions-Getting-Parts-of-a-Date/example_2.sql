-- Day 053 · Date and Time Functions: Getting Parts of a Date — Grouping by month and quarter
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    DATEPART(quarter, OrderDate) AS Qtr,
    COUNT(*)                     AS Orders,
    SUM(Sales)                   AS TotalSales
FROM Orders
GROUP BY DATEPART(quarter, OrderDate)
ORDER BY Qtr;

SELECT DATETRUNC(month, OrderDate) AS MonthStart, SUM(Sales) AS TotalSales
FROM Orders
GROUP BY DATETRUNC(month, OrderDate)
ORDER BY MonthStart;
