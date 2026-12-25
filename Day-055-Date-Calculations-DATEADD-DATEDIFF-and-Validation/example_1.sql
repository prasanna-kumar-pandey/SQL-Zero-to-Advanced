-- Day 055 · Date Calculations: DATEADD, DATEDIFF and Validation — Shipping time and due dates
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID,
    OrderDate,
    ShipDate,
    DATEDIFF(day, OrderDate, ShipDate)    AS DaysToShip,
    DATEADD(day, 30, OrderDate)           AS PaymentDue,
    DATEADD(month, 12, OrderDate)         AS WarrantyEnd
FROM Orders;

SELECT AVG(DATEDIFF(day, OrderDate, ShipDate)) AS AvgDaysToShip
FROM Orders
WHERE ShipDate IS NOT NULL;
