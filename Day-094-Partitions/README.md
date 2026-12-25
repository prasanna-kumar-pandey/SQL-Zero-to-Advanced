# Day 094 · Partitions

_Performance Optimization_

## What is partitioning?
**Table partitioning** splits one big table into **parts by a column** (usually a date), stored separately but still queried as **one table**.
```
Orders (one logical table)
 ├── partition 1: 2023
 ├── partition 2: 2024
 └── partition 3: 2025
```

## Benefits
- **Partition elimination**: `WHERE OrderDate >= '2025-01-01'` reads only the 2025 partition.
- **Easy data management**: load or remove a whole year in seconds with `SWITCH`, archive old partitions to cheaper storage.
- Maintenance per partition (rebuild only the current one).

## The three steps in SQL Server
1. **Partition function**: the boundary values: `CREATE PARTITION FUNCTION pf_Year (DATE) AS RANGE RIGHT FOR VALUES ('2024-01-01', '2025-01-01');`
2. **Partition scheme**: maps partitions to filegroups: `CREATE PARTITION SCHEME ps_Year AS PARTITION pf_Year ALL TO ([PRIMARY]);`
3. **Create the table ON the scheme**: `CREATE TABLE ... ON ps_Year(OrderDate);`

`RANGE RIGHT` = the boundary value belongs to the partition on its right (good for dates).

Partitioning helps **very large** tables (tens of millions of rows and more). For small tables, indexes are enough.

## Examples

### Example 1: Create a partitioned orders table  ([`example_1.sql`](example_1.sql))

```sql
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
```

### Example 2: See which partition each row went to  ([`example_2.sql`](example_2.sql))

```sql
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
```

### Example 3: Partition elimination and cleaning up  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
SET STATISTICS IO ON;
SELECT SUM(Sales) FROM Orders_Partitioned WHERE OrderDate >= '2025-01-01' AND OrderDate < '2026-01-01';
SET STATISTICS IO OFF;
GO
DROP TABLE Orders_Partitioned;
DROP PARTITION SCHEME ps_OrderYear;
DROP PARTITION FUNCTION pf_OrderYear;
```

## Practice

1. Partition a meter-readings table by month for 2025.
2. What is the difference between RANGE LEFT and RANGE RIGHT?
3. When is partitioning NOT worth it?
4. How would you remove all 2023 data from a partitioned table in one second?

---

[⬅ Day 093](../Day-093-Execution-Plans-and-Query-Tuning/README.md) · [🏠 Home](../README.md) · [Day 095 ➡](../Day-095-SQL-Performance-Tips-Part-1-Fetching-and-Filtering-Data/README.md)
