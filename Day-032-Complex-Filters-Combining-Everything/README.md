# Day 032 · Complex Filters: Combining Everything

_Filtering Data_

## A checklist for writing a WHERE
1. Write each condition on its own line.
2. Put conditions that belong together in **parentheses**.
3. Think about **NULLs**: does a NULL row need to be included?
4. Prefer `IN` over long `OR` chains, `BETWEEN` for ranges.
5. Test with a small result and check by eye.

## Filtering vs other clauses
| Want | Use |
|------|-----|
| remove rows before grouping | `WHERE` |
| remove groups | `HAVING` |
| keep the first n rows | `TOP` / `OFFSET-FETCH` |
| remove duplicates | `DISTINCT` |
| filter on a window function result | a subquery or CTE (Day 79) |

## Making filters fast (preview of Day 95)
- Avoid functions on the column: `WHERE YEAR(OrderDate) = 2025` is slower than `WHERE OrderDate >= '2025-01-01' AND OrderDate < '2026-01-01'` (the second can use an index: "SARGable").
- Avoid leading `%` in LIKE when possible.

## Examples

### Example 1: A realistic multi-condition filter  ([`example_1.sql`](example_1.sql))

```sql
-- Big electronics-or-furniture orders from 2025 Q1-Q2 that were not cancelled
SELECT OrderID, ProductID, OrderDate, OrderStatus, Sales
FROM Orders
WHERE ProductID IN (101, 102, 105, 106, 108)
  AND OrderDate BETWEEN '2025-01-01' AND '2025-06-30'
  AND OrderStatus <> 'Cancelled'
  AND Sales >= 10000
ORDER BY Sales DESC;
```

### Example 2: Mixing LIKE, IN and NULL checks  ([`example_2.sql`](example_2.sql))

```sql
SELECT FirstName, LastName, City, Score
FROM Customers
WHERE (City LIKE '%i%' OR Country IN ('USA', 'UK'))
  AND (Score >= 500 OR Score IS NULL);
```

### Example 3: A SARGable date filter vs a function on the column  ([`example_3.sql`](example_3.sql))

```sql
-- Same result, but the first can use an index on OrderDate
SELECT OrderID, OrderDate FROM Orders
WHERE OrderDate >= '2025-03-01' AND OrderDate < '2025-04-01';

SELECT OrderID, OrderDate FROM Orders
WHERE MONTH(OrderDate) = 3 AND YEAR(OrderDate) = 2025;
```

## Practice

1. Employees in Sales or IT, born after 1989, earning between 60,000 and 90,000.
2. Customers from India whose first name starts with a letter between A and P and who have a score.
3. Orders shipped within 3 days of ordering, excluding Mumbai.
4. Rewrite `WHERE YEAR(JoinDate) = 2024` in a SARGable way.

---

[⬅ Day 031](../Day-031-Filtering-NULLs-IS-NULL-and-IS-NOT-NULL/README.md) · [🏠 Home](../README.md) · [Day 033 ➡](../Day-033-Combining-Data-Joins-vs-Set-Operators/README.md)
