-- Day 033 · Combining Data: Joins vs Set Operators — A first set operation
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Orders of 2025 and old orders, one list (rows stacked)
SELECT OrderID, OrderDate, Sales FROM Orders
UNION ALL
SELECT OrderID, OrderDate, Sales FROM OrdersArchive;
