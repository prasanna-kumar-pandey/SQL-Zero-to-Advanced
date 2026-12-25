-- Day 056 · NULL Functions: ISNULL and COALESCE — COALESCE with several fallbacks
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID,
    ShipDate,
    COALESCE(ShipDate, DATEADD(day, 5, OrderDate)) AS ExpectedShipDate,
    COALESCE(ShipCity, 'Unknown')                 AS City
FROM Orders;
