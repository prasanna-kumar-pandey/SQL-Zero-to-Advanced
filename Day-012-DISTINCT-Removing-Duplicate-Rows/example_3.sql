-- Day 012 · DISTINCT: Removing Duplicate Rows — COUNT vs COUNT(DISTINCT)
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    COUNT(*)                   AS AllOrders,
    COUNT(DISTINCT CustomerID) AS DifferentCustomers,
    COUNT(DISTINCT ProductID)  AS DifferentProducts
FROM Orders;
