# Day 095 · SQL Performance Tips (Part 1): Fetching and Filtering Data

_Performance Optimization_

## Fetching data
1. **Select only the columns you need**, not `SELECT *`.
2. Avoid `DISTINCT` and `ORDER BY` unless required (they sort).
3. Use `TOP`/`OFFSET-FETCH` to limit rows while exploring big tables.

## Filtering
4. Index the columns that are filtered often.
5. Keep predicates **SARGable**: no functions on indexed columns.
6. Avoid leading wildcards `LIKE '%x'` on big tables (use full-text search).
7. Use `IN` instead of many `OR`s on the same column.
8. Filter **as early as possible** (WHERE before GROUP BY; filter inside CTEs/subqueries).
9. Match data types: comparing VARCHAR to NVARCHAR or a number to text causes implicit conversion and scans.

## Joins
10. Join on **indexed** key columns of the same type.
11. Prefer explicit `JOIN ... ON` over old comma joins.
12. Filter and aggregate **before** joining big tables when possible.
13. Use `EXISTS` instead of `IN`/`JOIN` when you only need to check existence.
14. Avoid joining on expressions (`ON YEAR(a.d) = b.y`).
15. Watch for fan-out (rows multiplying) after joins.

## Examples

### Example 1: Fewer columns, early filtering  ([`example_1.sql`](example_1.sql))

```sql
-- Wasteful: all columns of all orders, then filter in the app
-- SELECT * FROM Orders;

-- Better: only what is needed, filtered in SQL
SELECT OrderID, OrderDate, Sales
FROM Orders
WHERE OrderStatus = 'Delivered'
  AND OrderDate >= '2025-03-01';
```

### Example 2: IN instead of many ORs, EXISTS for existence  ([`example_2.sql`](example_2.sql))

```sql
SELECT FirstName FROM Customers WHERE Country = 'India' OR Country = 'USA' OR Country = 'UK';
SELECT FirstName FROM Customers WHERE Country IN ('India', 'USA', 'UK');

SELECT c.FirstName
FROM Customers AS c
WHERE EXISTS (SELECT 1 FROM Orders AS o WHERE o.CustomerID = c.CustomerID AND o.Sales > 40000);
```

### Example 3: Aggregate before joining  ([`example_3.sql`](example_3.sql))

```sql
-- Join first, then aggregate (more rows flow through the join)
SELECT c.Country, SUM(o.Sales) AS Sales
FROM Orders AS o JOIN Customers AS c ON o.CustomerID = c.CustomerID
GROUP BY c.Country;

-- Aggregate first, then join the small result
WITH CustomerSales AS (
    SELECT CustomerID, SUM(Sales) AS Sales FROM Orders GROUP BY CustomerID
)
SELECT c.Country, SUM(s.Sales) AS Sales
FROM CustomerSales AS s JOIN Customers AS c ON s.CustomerID = c.CustomerID
GROUP BY c.Country;
```

## Practice

1. Rewrite `SELECT * FROM Orders WHERE YEAR(OrderDate) = 2025` following the tips.
2. Find an implicit conversion problem: `WHERE CustomerID = '3'`. Is it harmful here?
3. Rewrite a query that joins two big tables and then filters, so it filters first.
4. List three tips you will apply to your own queries.

---

[⬅ Day 094](../Day-094-Partitions/README.md) · [🏠 Home](../README.md) · [Day 096 ➡](../Day-096-SQL-Performance-Tips-Part-2-Aggregation-Subqueries-DDL-and-Loading/README.md)
