-- Day 094 · Partitions — See which partition each row went to
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SELECT
    p.partition_number,
    p.rows,
    rv.value AS LowerBoundary
FROM sys.partitions AS p
JOIN sys.indexes AS i ON p.object_id = i.object_id AND p.index_id = i.index_id
LEFT JOIN sys.partition_range_values AS rv
       ON rv.function_id = (SELECT function_id FROM sys.partition_functions WHERE name = 'pf_OrderYear')
      AND rv.boundary_id = p.partition_number - 1
WHERE p.object_id = OBJECT_ID('Orders_Partitioned');

SELECT $PARTITION.pf_OrderYear(OrderDate) AS PartitionNo, COUNT(*) AS Rows_
FROM Orders_Partitioned
GROUP BY $PARTITION.pf_OrderYear(OrderDate);
