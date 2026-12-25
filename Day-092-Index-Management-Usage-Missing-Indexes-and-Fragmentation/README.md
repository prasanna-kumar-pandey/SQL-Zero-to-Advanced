# Day 092 · Index Management: Usage, Missing Indexes and Fragmentation

_Performance Optimization_

## Monitoring indexes (SQL Server DMVs)
| Question | View |
|----------|------|
| is an index used? | `sys.dm_db_index_usage_stats` (seeks, scans, lookups vs updates) |
| which indexes would help? | `sys.dm_db_missing_index_details` (suggestions: review, don't blindly create) |
| how fragmented is it? | `sys.dm_db_index_physical_stats` |
| duplicate indexes | compare key columns in `sys.index_columns` |

## Maintenance
| Fragmentation | Action |
|---------------|--------|
| < 10 % | nothing |
| 10–30 % | `ALTER INDEX ... REORGANIZE` (online, light) |
| > 30 % | `ALTER INDEX ... REBUILD` (rebuilds from scratch) |
Also keep **statistics** up to date (`UPDATE STATISTICS T`): the optimiser uses them to estimate row counts and choose plans.

## Rules of thumb
- Drop indexes that are never read but always updated.
- Avoid duplicates and overlapping indexes.
- Re-check indexes when queries change.
- Big tables: schedule maintenance at night (SQL Agent jobs).

## Examples

### Example 1: Index usage statistics  ([`example_1.sql`](example_1.sql))

```sql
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
```

### Example 2: Missing index suggestions  ([`example_2.sql`](example_2.sql))

```sql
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
```

### Example 3: Fragmentation, rebuild, reorganize and statistics  ([`example_3.sql`](example_3.sql))

```sql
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
```

## Practice

1. Run some queries, then check which indexes were used.
2. Read the missing-index suggestions. Would you create all of them?
3. What is the difference between REORGANIZE and REBUILD?
4. Why do outdated statistics lead to slow queries?

---

[⬅ Day 091](../Day-091-Index-Types-Unique-Composite-Covering-Filtered-and-Columnstore/README.md) · [🏠 Home](../README.md) · [Day 093 ➡](../Day-093-Execution-Plans-and-Query-Tuning/README.md)
