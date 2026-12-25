-- Day 014 · Query Order and Execution Order: Putting It All Together — A practice set on ShopDB
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- 1) Total sales per month of 2025 (month number)
SELECT MONTH(OrderDate) AS MonthNo, SUM(Sales) AS TotalSales
FROM Orders
GROUP BY MONTH(OrderDate)
ORDER BY MonthNo;

-- 2) The best sales person by total sales (excluding cancelled orders)
SELECT TOP 1 SalesPersonID, SUM(Sales) AS TotalSales
FROM Orders
WHERE OrderStatus <> 'Cancelled'
GROUP BY SalesPersonID
ORDER BY TotalSales DESC;

-- 3) Distinct cities we shipped to, alphabetically
SELECT DISTINCT ShipCity
FROM Orders
ORDER BY ShipCity;
