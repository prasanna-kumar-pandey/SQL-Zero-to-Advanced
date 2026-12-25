-- Day 039 · RIGHT ANTI JOIN and FULL ANTI JOIN — Full anti join between Orders and the archive
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Orders that are only in one of the two tables
SELECT o.OrderID AS InOrders, a.OrderID AS InArchive
FROM Orders AS o
FULL JOIN OrdersArchive AS a ON o.OrderID = a.OrderID
WHERE o.OrderID IS NULL OR a.OrderID IS NULL
ORDER BY COALESCE(o.OrderID, a.OrderID);
