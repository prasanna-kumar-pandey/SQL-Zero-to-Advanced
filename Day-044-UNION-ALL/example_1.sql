-- Day 044 · UNION ALL — Combine current and archived orders
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT 'Orders' AS SourceTable, OrderID, OrderDate, Sales FROM Orders
UNION ALL
SELECT 'OrdersArchive', OrderID, OrderDate, Sales FROM OrdersArchive
ORDER BY OrderDate;
