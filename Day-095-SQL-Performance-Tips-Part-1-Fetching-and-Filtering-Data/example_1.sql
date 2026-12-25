-- Day 095 · SQL Performance Tips (Part 1): Fetching and Filtering Data — Fewer columns, early filtering
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Wasteful: all columns of all orders, then filter in the app
-- SELECT * FROM Orders;

-- Better: only what is needed, filtered in SQL
SELECT OrderID, OrderDate, Sales
FROM Orders
WHERE OrderStatus = 'Delivered'
  AND OrderDate >= '2025-03-01';
