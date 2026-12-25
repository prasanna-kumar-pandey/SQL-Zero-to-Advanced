-- Day 094 · Partitions — Create a partitioned orders table
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
CREATE PARTITION FUNCTION pf_OrderYear (DATE)
AS RANGE RIGHT FOR VALUES ('2024-01-01', '2025-01-01', '2026-01-01');
GO
CREATE PARTITION SCHEME ps_OrderYear
AS PARTITION pf_OrderYear ALL TO ([PRIMARY]);
GO
CREATE TABLE Orders_Partitioned (
    OrderID INT, OrderDate DATE, Sales INT
) ON ps_OrderYear (OrderDate);
GO
INSERT INTO Orders_Partitioned SELECT OrderID, OrderDate, Sales FROM Orders;
INSERT INTO Orders_Partitioned SELECT OrderID, OrderDate, Sales FROM OrdersArchive;
