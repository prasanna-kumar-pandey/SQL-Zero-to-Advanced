-- Day 028 · BETWEEN: Ranges — The DATETIME trap and the safe pattern
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- CreatedAt has a time part: this misses orders created during 22 March
SELECT OrderID, CreatedAt FROM Orders
WHERE CreatedAt BETWEEN '2025-03-01' AND '2025-03-22';

-- Safe: from the start of the first day to before the day after the last day
SELECT OrderID, CreatedAt FROM Orders
WHERE CreatedAt >= '2025-03-01' AND CreatedAt < '2025-03-23';
