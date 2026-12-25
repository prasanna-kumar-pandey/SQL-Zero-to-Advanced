-- Day 045 · EXCEPT — New orders not in the archive, and the other way
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT OrderID FROM Orders
EXCEPT
SELECT OrderID FROM OrdersArchive;     -- everything except 1001

SELECT OrderID FROM OrdersArchive
EXCEPT
SELECT OrderID FROM Orders;            -- 901..905
