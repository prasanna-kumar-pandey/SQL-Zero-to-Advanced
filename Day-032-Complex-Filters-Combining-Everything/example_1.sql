-- Day 032 · Complex Filters: Combining Everything — A realistic multi-condition filter
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Big electronics-or-furniture orders from 2025 Q1-Q2 that were not cancelled
SELECT OrderID, ProductID, OrderDate, OrderStatus, Sales
FROM Orders
WHERE ProductID IN (101, 102, 105, 106, 108)
  AND OrderDate BETWEEN '2025-01-01' AND '2025-06-30'
  AND OrderStatus <> 'Cancelled'
  AND Sales >= 10000
ORDER BY Sales DESC;
