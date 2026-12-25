-- Day 043 · Set Operators Rules and UNION — UNION removes the duplicate order
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Order 1001 is in both tables; UNION shows it once
SELECT OrderID, OrderDate, Sales FROM Orders
UNION
SELECT OrderID, OrderDate, Sales FROM OrdersArchive
ORDER BY OrderID;
