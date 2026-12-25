-- Day 094 · Partitions — Partition elimination and cleaning up
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SET STATISTICS IO ON;
SELECT SUM(Sales) FROM Orders_Partitioned WHERE OrderDate >= '2025-01-01' AND OrderDate < '2026-01-01';
SET STATISTICS IO OFF;
GO
DROP TABLE Orders_Partitioned;
DROP PARTITION SCHEME ps_OrderYear;
DROP PARTITION FUNCTION pf_OrderYear;
