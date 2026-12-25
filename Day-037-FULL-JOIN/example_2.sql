-- Day 037 · FULL JOIN — Reconciling two lists
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Which orders are in the current table only, in the archive only, or in both?
SELECT
    COALESCE(o.OrderID, a.OrderID) AS OrderID,
    CASE
        WHEN a.OrderID IS NULL THEN 'Orders only'
        WHEN o.OrderID IS NULL THEN 'Archive only'
        ELSE 'Both'
    END AS WhereFound
FROM Orders AS o
FULL JOIN OrdersArchive AS a ON o.OrderID = a.OrderID
ORDER BY OrderID;
