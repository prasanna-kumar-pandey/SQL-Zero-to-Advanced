-- Day 054 · Date Formatting and Type Conversion: FORMAT, CONVERT, CAST — FORMAT and CONVERT for dates and numbers
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] FORMAT and CONVERT styles
SELECT
    OrderDate,
    FORMAT(OrderDate, 'dd-MM-yyyy')        AS Indian,
    FORMAT(OrderDate, 'dd MMM yyyy')       AS Readable,
    FORMAT(OrderDate, 'yyyy-MM')           AS YearMonth,
    CONVERT(VARCHAR(10), OrderDate, 103)   AS Style103,
    FORMAT(Sales, 'N0')                    AS SalesWithCommas,
    FORMAT(Sales, 'C', 'en-IN')            AS Rupees
FROM Orders;
