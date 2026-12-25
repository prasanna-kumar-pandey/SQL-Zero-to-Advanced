-- Day 065 · Window Aggregate Functions: SUM — Monthly sales with a cumulative year-to-date total
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    MonthNo,
    MonthSales,
    SUM(MonthSales) OVER (ORDER BY MonthNo ROWS UNBOUNDED PRECEDING) AS YearToDate
FROM (
    SELECT MONTH(OrderDate) AS MonthNo, SUM(Sales) AS MonthSales
    FROM Orders
    GROUP BY MONTH(OrderDate)
) AS m
ORDER BY MonthNo;
