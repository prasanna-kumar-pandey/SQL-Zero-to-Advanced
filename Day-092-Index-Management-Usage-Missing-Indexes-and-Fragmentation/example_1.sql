-- Day 092 · Index Management: Usage, Missing Indexes and Fragmentation — Index usage statistics
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SELECT
    OBJECT_NAME(s.object_id) AS TableName,
    i.name                   AS IndexName,
    s.user_seeks, s.user_scans, s.user_lookups, s.user_updates,
    s.last_user_seek
FROM sys.dm_db_index_usage_stats AS s
JOIN sys.indexes AS i ON s.object_id = i.object_id AND s.index_id = i.index_id
WHERE s.database_id = DB_ID()
ORDER BY s.user_updates DESC;
