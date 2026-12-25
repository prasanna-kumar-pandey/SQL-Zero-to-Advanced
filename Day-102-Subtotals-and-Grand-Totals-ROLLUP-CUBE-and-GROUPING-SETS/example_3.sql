-- Day 102 · Subtotals and Grand Totals: ROLLUP, CUBE and GROUPING SETS — GROUPING SETS: exactly the totals a dashboard needs
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Sales per month, per salesperson, and overall, in one query
SELECT
    MONTH(OrderDate)  AS OrderMonth,
    SalesPersonID,
    SUM(Sales)        AS TotalSales,
    CASE GROUPING_ID(MONTH(OrderDate), SalesPersonID)
         WHEN 1 THEN 'per month'
         WHEN 2 THEN 'per salesperson'
         WHEN 3 THEN 'grand total' END AS TotalType
FROM Orders
GROUP BY GROUPING SETS ((MONTH(OrderDate)), (SalesPersonID), ())
ORDER BY GROUPING_ID(MONTH(OrderDate), SalesPersonID), OrderMonth, SalesPersonID;

-- The same with UNION ALL (longer, and reads the table three times)
SELECT MONTH(OrderDate) AS OrderMonth, NULL AS SalesPersonID, SUM(Sales) AS TotalSales FROM Orders GROUP BY MONTH(OrderDate)
UNION ALL
SELECT NULL, SalesPersonID, SUM(Sales) FROM Orders GROUP BY SalesPersonID
UNION ALL
SELECT NULL, NULL, SUM(Sales) FROM Orders;
