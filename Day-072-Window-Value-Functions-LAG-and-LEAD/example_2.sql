-- Day 072 · Window Value Functions: LAG and LEAD — Days between a customer's orders
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    CustomerID, OrderID, OrderDate,
    LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate)  AS PrevOrder,
    DATEDIFF(day, LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate), OrderDate) AS DaysSincePrev,
    LEAD(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS NextOrder
FROM Orders
ORDER BY CustomerID, OrderDate;
