-- Day 090 · Indexes Basics: Heap, Clustered and Non-Clustered — Listing the indexes of ShopDB
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] system catalogue views
SELECT
    t.name AS TableName,
    i.name AS IndexName,
    i.type_desc,
    i.is_primary_key,
    i.is_unique
FROM sys.indexes AS i
JOIN sys.tables  AS t ON i.object_id = t.object_id
ORDER BY t.name, i.index_id;
