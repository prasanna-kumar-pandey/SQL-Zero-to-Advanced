-- Day 090 · Indexes Basics: Heap, Clustered and Non-Clustered — A heap and a clustered index
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] CLUSTERED / NONCLUSTERED keywords and DROP INDEX ... ON
SELECT * INTO Demo_Heap FROM Orders;                         -- SELECT INTO creates a heap
CREATE CLUSTERED INDEX CIX_Demo_OrderDate ON Demo_Heap (OrderDate);   -- now sorted by date
CREATE NONCLUSTERED INDEX IX_Demo_Customer ON Demo_Heap (CustomerID) INCLUDE (Sales);
EXEC sp_helpindex 'Demo_Heap';
DROP INDEX IX_Demo_Customer ON Demo_Heap;
DROP TABLE Demo_Heap;
