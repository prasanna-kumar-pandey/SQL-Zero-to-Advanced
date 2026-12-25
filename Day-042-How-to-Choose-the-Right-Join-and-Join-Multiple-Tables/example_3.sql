-- Day 042 · How to Choose the Right Join and Join Multiple Tables — Detecting fan-out: check counts after each join
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT COUNT(*) AS OrdersOnly FROM Orders;
SELECT COUNT(*) AS AfterCustomerJoin FROM Orders o JOIN Customers c ON o.CustomerID = c.CustomerID;
-- Joining the archive on CustomerID (not unique there) multiplies rows:
SELECT COUNT(*) AS AfterArchiveJoin
FROM Orders o JOIN OrdersArchive a ON o.CustomerID = a.CustomerID;
