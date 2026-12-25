# Day 068 · Window Ranking: ROW_NUMBER

_Aggregation & Analytical Functions_

## ROW_NUMBER()
Gives a **unique** sequential number to each row in the window, by the ORDER BY: 1, 2, 3 … Ties get **different** numbers (which one is first among ties is arbitrary unless you add more ORDER BY columns).
```sql
ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY OrderDate DESC)
```
ORDER BY is **required**.

## Classic uses
| Task | How |
|------|-----|
| **Top-N per group** | number rows per group, keep `rn <= N` |
| **Latest record per key** | `ORDER BY UpdatedAt DESC`, keep `rn = 1` |
| **Remove duplicates** | `PARTITION BY` the duplicate columns, keep `rn = 1` (or `DELETE ... WHERE rn > 1`) |
| **Generate IDs / surrogate keys** | `ROW_NUMBER() OVER (ORDER BY ...)` |
| **Paging** | rows 11–20 by `rn BETWEEN 11 AND 20` |

## Examples

### Example 1: Numbering rows  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    OrderID, Sales,
    ROW_NUMBER() OVER (ORDER BY Sales DESC) AS SalesRank
FROM Orders;
```

### Example 2: Top 2 orders per customer and the latest order per customer  ([`example_2.sql`](example_2.sql))

```sql
SELECT *
FROM (
    SELECT OrderID, CustomerID, Sales,
           ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY Sales DESC, OrderID) AS rn
    FROM Orders
) AS t
WHERE rn <= 2
ORDER BY CustomerID, rn;

SELECT *
FROM (
    SELECT OrderID, CustomerID, OrderDate,
           ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY OrderDate DESC) AS rn
    FROM Orders
) AS t
WHERE rn = 1;
```

### Example 3: Removing duplicates  ([`example_3.sql`](example_3.sql))

```sql
-- The combined order list has OrderID 1001 twice; keep one copy
SELECT OrderID, OrderDate, Sales
FROM (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY OrderID ORDER BY CreatedAt DESC) AS rn
    FROM (SELECT * FROM Orders UNION ALL SELECT * FROM OrdersArchive) AS AllOrders
) AS t
WHERE rn = 1
ORDER BY OrderID;
```

## Practice

1. The highest-paid employee of each department.
2. Each customer's first order.
3. Give every product a new code number by price order.
4. Delete the duplicate rows of a copy of the combined order list, keeping the newest.

---

[⬅ Day 067](../Day-067-Window-Aggregate-Functions-MIN-and-MAX/README.md) · [🏠 Home](../README.md) · [Day 069 ➡](../Day-069-Window-Ranking-RANK-and-DENSE-RANK/README.md)
