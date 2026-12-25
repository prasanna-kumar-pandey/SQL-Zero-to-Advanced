-- Day 067 · Window Aggregate Functions: MIN and MAX — Min-max scaling and running maximum
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    ProductName, Price,
    ROUND(1.0 * (Price - MIN(Price) OVER ()) / (MAX(Price) OVER () - MIN(Price) OVER ()), 3) AS ScaledPrice
FROM Products
ORDER BY Price;

SELECT OrderID, OrderDate, Sales,
       MAX(Sales) OVER (ORDER BY OrderDate ROWS UNBOUNDED PRECEDING) AS BiggestSaleSoFar
FROM Orders;
