-- Day 053 · Date and Time Functions: Getting Parts of a Date — Parts of the order date
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID,
    OrderDate,
    YEAR(OrderDate)               AS OrderYear,
    MONTH(OrderDate)              AS OrderMonth,
    DAY(OrderDate)                AS OrderDay,
    DATEPART(quarter, OrderDate)  AS OrderQuarter,
    DATENAME(month, OrderDate)    AS MonthName,
    EOMONTH(OrderDate)            AS MonthEnd
FROM Orders;
