# Day 044 · UNION ALL

_Combining Data_

## Keep everything
`UNION ALL` stacks the rows of both queries and **keeps duplicates**.
- **Faster** than UNION (no duplicate check).
- Use it when duplicates are impossible or wanted (e.g. combining monthly tables, then counting).
- Typical: combining current and archive tables, data from several regions, several source systems.

| | UNION | UNION ALL |
|--|-------|-----------|
| duplicates | removed | kept |
| speed | slower | faster |
| use | unique list | combine all rows |

Tip: to **find** duplicates between two tables, UNION ALL then GROUP BY with `HAVING COUNT(*) > 1`.

## Examples

### Example 1: Combine current and archived orders  ([`example_1.sql`](example_1.sql))

```sql
SELECT 'Orders' AS SourceTable, OrderID, OrderDate, Sales FROM Orders
UNION ALL
SELECT 'OrdersArchive', OrderID, OrderDate, Sales FROM OrdersArchive
ORDER BY OrderDate;
```

### Example 2: Total sales over both tables  ([`example_2.sql`](example_2.sql))

```sql
SELECT YEAR(OrderDate) AS SalesYear, SUM(Sales) AS TotalSales, COUNT(*) AS Orders
FROM (
    SELECT OrderDate, Sales FROM Orders
    UNION ALL
    SELECT OrderDate, Sales FROM OrdersArchive
) AS AllOrders
GROUP BY YEAR(OrderDate);
```

### Example 3: Finding duplicates across tables  ([`example_3.sql`](example_3.sql))

```sql
SELECT OrderID, COUNT(*) AS Times
FROM (
    SELECT OrderID FROM Orders
    UNION ALL
    SELECT OrderID FROM OrdersArchive
) AS t
GROUP BY OrderID
HAVING COUNT(*) > 1;
```

## Practice

1. Count the rows of `Orders UNION Archive` and `Orders UNION ALL Archive`. Explain the difference.
2. Total quantity per product over both tables.
3. When is UNION ALL wrong to use?
4. Combine the first names of customers and employees and count how often each name appears.

---

[⬅ Day 043](../Day-043-Set-Operators-Rules-and-UNION/README.md) · [🏠 Home](../README.md) · [Day 045 ➡](../Day-045-EXCEPT/README.md)
