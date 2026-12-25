-- Day 080 · Multiple and Nested CTEs (Non-Recursive) — Month-over-month growth with chained CTEs
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

WITH
Monthly AS (
    SELECT MONTH(OrderDate) AS MonthNo, SUM(Sales) AS Sales
    FROM Orders
    WHERE OrderStatus <> 'Cancelled'
    GROUP BY MONTH(OrderDate)
),
WithPrevious AS (
    SELECT MonthNo, Sales, LAG(Sales) OVER (ORDER BY MonthNo) AS PrevSales
    FROM Monthly
)
SELECT MonthNo, Sales, PrevSales,
       ROUND(100.0 * (Sales - PrevSales) / PrevSales, 1) AS GrowthPct
FROM WithPrevious
ORDER BY MonthNo;
