-- Day 044 · UNION ALL — Finding duplicates across tables
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT OrderID, COUNT(*) AS Times
FROM (
    SELECT OrderID FROM Orders
    UNION ALL
    SELECT OrderID FROM OrdersArchive
) AS t
GROUP BY OrderID
HAVING COUNT(*) > 1;
