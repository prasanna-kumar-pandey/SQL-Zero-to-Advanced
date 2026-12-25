-- Day 060 · CASE Use Cases: Conditional Aggregation and Data Cleaning — Pivot order statuses into columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    YEAR(OrderDate) AS OrderYear,
    SUM(CASE WHEN OrderStatus = 'Delivered' THEN 1 ELSE 0 END) AS Delivered,
    SUM(CASE WHEN OrderStatus = 'Shipped'   THEN 1 ELSE 0 END) AS Shipped,
    SUM(CASE WHEN OrderStatus = 'Pending'   THEN 1 ELSE 0 END) AS Pending,
    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled,
    COUNT(*)                                                   AS Total
FROM Orders
GROUP BY YEAR(OrderDate);
