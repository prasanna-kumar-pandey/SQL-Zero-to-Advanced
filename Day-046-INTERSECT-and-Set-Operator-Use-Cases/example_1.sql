-- Day 046 · INTERSECT and Set Operator Use Cases — Returning customers
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT CustomerID FROM Orders
INTERSECT
SELECT CustomerID FROM OrdersArchive;
