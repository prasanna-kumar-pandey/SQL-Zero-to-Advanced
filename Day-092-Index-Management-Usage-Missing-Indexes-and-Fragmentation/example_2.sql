-- Day 092 · Index Management: Usage, Missing Indexes and Fragmentation — Missing index suggestions
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SELECT
    d.statement           AS TableName,
    d.equality_columns,
    d.inequality_columns,
    d.included_columns,
    s.user_seeks,
    s.avg_user_impact
FROM sys.dm_db_missing_index_details AS d
JOIN sys.dm_db_missing_index_groups AS g ON d.index_handle = g.index_handle
JOIN sys.dm_db_missing_index_group_stats AS s ON g.index_group_handle = s.group_handle
WHERE d.database_id = DB_ID()
ORDER BY s.avg_user_impact DESC;
