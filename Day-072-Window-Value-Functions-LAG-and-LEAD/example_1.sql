-- Day 072 · Window Value Functions: LAG and LEAD — Month-over-month change
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    MonthNo,
    MonthSales,
    LAG(MonthSales) OVER (ORDER BY MonthNo)                         AS PrevMonth,
    MonthSales - LAG(MonthSales) OVER (ORDER BY MonthNo)            AS Change,
    ROUND(100.0 * (MonthSales - LAG(MonthSales) OVER (ORDER BY MonthNo))
          / LAG(MonthSales) OVER (ORDER BY MonthNo), 1)             AS ChangePct
FROM (
    SELECT MONTH(OrderDate) AS MonthNo, SUM(Sales) AS MonthSales
    FROM Orders GROUP BY MONTH(OrderDate)
) AS m
ORDER BY MonthNo;
