-- Day 092 · Index Management: Usage, Missing Indexes and Fragmentation — Fragmentation, rebuild, reorganize and statistics
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SELECT
    OBJECT_NAME(ps.object_id) AS TableName,
    i.name AS IndexName,
    ps.avg_fragmentation_in_percent,
    ps.page_count
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, 'LIMITED') AS ps
JOIN sys.indexes AS i ON ps.object_id = i.object_id AND ps.index_id = i.index_id;

ALTER INDEX PK_Orders ON Orders REORGANIZE;
ALTER INDEX PK_Orders ON Orders REBUILD;
UPDATE STATISTICS Orders;
