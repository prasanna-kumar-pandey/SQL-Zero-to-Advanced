# Day 096 · SQL Performance Tips (Part 2): Aggregation, Subqueries, DDL and Loading

_Performance Optimization_

## Unions, aggregation and subqueries
16. Use `UNION ALL` instead of `UNION` when duplicates are impossible.
17. For big aggregations on analytical tables, use **columnstore** indexes.
18. Pre-aggregate into summary tables for dashboards.
19. Replace correlated subqueries that run per row with joins or window functions.
20. Use CTEs for readability, temp tables for reuse of big intermediate results.

## Table design (DDL)
21. Choose the **right data types** and smallest sizes (`DATE` not `DATETIME2` if no time; `INT` not `BIGINT` unless needed).
22. Avoid `VARCHAR(MAX)`/`NVARCHAR(MAX)` unless necessary.
23. Use `NOT NULL` where possible and define **primary and foreign keys**.
24. Every table should have a clustered index (usually the primary key).
25. Index foreign key columns used in joins.
26. Normalise to avoid duplicated data (OLTP); denormalise wisely for reporting (OLAP / star schema).

## Loading and maintenance
27. Load in **batches** (e.g. 10,000 rows), not row by row, and avoid loops/cursors.
28. For big loads: drop or disable non-clustered indexes, load, rebuild.
29. Keep statistics up to date; rebuild fragmented indexes.
30. Partition very large tables by date.

**Most important tip:** measure first (execution plan, `STATISTICS IO/TIME`), change one thing, measure again.

## Examples

### Example 1: UNION ALL when duplicates cannot occur  ([`example_1.sql`](example_1.sql))

```sql
-- Different years cannot overlap, so UNION's duplicate check is wasted work
SELECT OrderID, Sales FROM Orders WHERE OrderDate >= '2025-01-01'
UNION ALL
SELECT OrderID, Sales FROM OrdersArchive WHERE OrderDate < '2025-01-01';
```

### Example 2: A correlated subquery replaced by a window function  ([`example_2.sql`](example_2.sql))

```sql
-- Per-row subquery
SELECT o.OrderID, o.Sales,
       (SELECT AVG(x.Sales) FROM Orders AS x WHERE x.ProductID = o.ProductID) AS ProductAvg
FROM Orders AS o;

-- One pass with a window function
SELECT OrderID, Sales, AVG(Sales) OVER (PARTITION BY ProductID) AS ProductAvg
FROM Orders;
```

### Example 3: Loading in batches instead of row by row  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only] a WHILE loop moving rows in batches of 5
SELECT * INTO Demo_Source FROM Orders;
SELECT TOP 0 * INTO Demo_Target FROM Orders;
DECLARE @Batch INT = 5, @Moved INT = 1;
WHILE @Moved > 0
BEGIN
    INSERT INTO Demo_Target
    SELECT TOP (@Batch) s.* FROM Demo_Source AS s
    WHERE NOT EXISTS (SELECT 1 FROM Demo_Target AS t WHERE t.OrderID = s.OrderID)
    ORDER BY s.OrderID;
    SET @Moved = @@ROWCOUNT;
END;
SELECT COUNT(*) AS Loaded FROM Demo_Target;
DROP TABLE Demo_Source;
DROP TABLE Demo_Target;
```

## Practice

1. Choose better data types for a table with Age INT, IsActive VARCHAR(5), Notes NVARCHAR(MAX).
2. Rewrite a query that uses UNION on two non-overlapping years.
3. Explain why loading row by row in a loop is slow.
4. Make a checklist from the 30 tips that you can stick next to your screen.

---

[⬅ Day 095](../Day-095-SQL-Performance-Tips-Part-1-Fetching-and-Filtering-Data/README.md) · [🏠 Home](../README.md) · [Day 097 ➡](../Day-097-AI-for-SQL-Generating-Queries-and-Explaining-Code/README.md)
