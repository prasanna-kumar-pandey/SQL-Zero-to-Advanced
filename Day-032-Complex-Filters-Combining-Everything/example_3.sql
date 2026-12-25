-- Day 032 · Complex Filters: Combining Everything — A SARGable date filter vs a function on the column
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Same result, but the first can use an index on OrderDate
SELECT OrderID, OrderDate FROM Orders
WHERE OrderDate >= '2025-03-01' AND OrderDate < '2025-04-01';

SELECT OrderID, OrderDate FROM Orders
WHERE MONTH(OrderDate) = 3 AND YEAR(OrderDate) = 2025;
