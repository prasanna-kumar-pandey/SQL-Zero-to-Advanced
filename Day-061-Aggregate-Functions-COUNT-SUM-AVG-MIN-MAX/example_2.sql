-- Day 061 · Aggregate Functions: COUNT, SUM, AVG, MIN, MAX — COUNT variations and NULLs
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    COUNT(*)                     AS AllRows,
    COUNT(ShipDate)              AS Shipped,
    COUNT(DISTINCT ShipCity)     AS Cities,
    COUNT(DISTINCT CustomerID)   AS Customers
FROM Orders;

SELECT AVG(Score) AS IntAvg, AVG(Score * 1.0) AS DecimalAvg, MIN(FirstName) AS FirstAlphabetically
FROM Customers;
