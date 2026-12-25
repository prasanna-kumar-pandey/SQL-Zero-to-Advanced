-- Day 028 · BETWEEN: Ranges — Date ranges on a DATE column
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Orders placed in the first quarter of 2025
SELECT OrderID, OrderDate FROM Orders
WHERE OrderDate BETWEEN '2025-01-01' AND '2025-03-31'
ORDER BY OrderDate;
