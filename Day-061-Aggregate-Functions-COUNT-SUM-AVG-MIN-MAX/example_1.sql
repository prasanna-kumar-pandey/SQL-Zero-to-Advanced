-- Day 061 · Aggregate Functions: COUNT, SUM, AVG, MIN, MAX — Whole-table summary
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    COUNT(*)            AS TotalOrders,
    SUM(Sales)          AS TotalSales,
    AVG(Sales)          AS AvgSale,
    MIN(Sales)          AS SmallestSale,
    MAX(Sales)          AS BiggestSale,
    MIN(OrderDate)      AS FirstOrder,
    MAX(OrderDate)      AS LastOrder
FROM Orders;
