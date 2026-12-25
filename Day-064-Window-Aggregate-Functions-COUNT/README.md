# Day 064 · Window Aggregate Functions: COUNT

_Aggregation & Analytical Functions_

## COUNT() OVER
| Expression | Gives on every row |
|------------|--------------------|
| `COUNT(*) OVER ()` | total number of rows |
| `COUNT(*) OVER (PARTITION BY x)` | rows in the row's group |
| `COUNT(col) OVER (...)` | non-NULL values in the window |
| `COUNT(*) OVER (ORDER BY d ROWS UNBOUNDED PRECEDING)` | running count |

## Use cases
1. **Overall/group counts next to details** without GROUP BY.
2. **Detect duplicates**: `COUNT(*) OVER (PARTITION BY key) > 1` marks rows whose key is repeated: very important in data cleaning and before setting a primary key.
3. **Data quality**: compare `COUNT(*)` with `COUNT(col)` per group to find missing values.
4. **Share**: rows of group / total rows.

## Examples

### Example 1: Counts next to every row  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    OrderID, CustomerID,
    COUNT(*) OVER ()                         AS TotalOrders,
    COUNT(*) OVER (PARTITION BY CustomerID)  AS OrdersOfCustomer
FROM Orders
ORDER BY CustomerID;
```

### Example 2: Finding duplicate keys  ([`example_2.sql`](example_2.sql))

```sql
-- OrderID 1001 appears twice when we combine both tables
SELECT *
FROM (
    SELECT OrderID, OrderDate, Sales,
           COUNT(*) OVER (PARTITION BY OrderID) AS Copies
    FROM (SELECT * FROM Orders UNION ALL SELECT * FROM OrdersArchive) AS AllOrders
) AS t
WHERE Copies > 1;
```

### Example 3: Missing values per group and running count  ([`example_3.sql`](example_3.sql))

```sql
SELECT DISTINCT
    Country,
    COUNT(*) OVER (PARTITION BY Country)      AS Customers,
    COUNT(Score) OVER (PARTITION BY Country)  AS WithScore
FROM Customers;

SELECT OrderID, OrderDate,
       COUNT(*) OVER (ORDER BY OrderDate ROWS UNBOUNDED PRECEDING) AS OrdersSoFar
FROM Orders;
```

## Practice

1. Show each employee with the number of employees in their department.
2. Check that CustomerID is unique in Customers using a window count.
3. Running number of customers who joined, ordered by JoinDate.
4. Show each order with the number of orders of the same product and status.

---

[⬅ Day 063](../Day-063-Window-Clauses-PARTITION-BY-ORDER-BY-and-the-Frame/README.md) · [🏠 Home](../README.md) · [Day 065 ➡](../Day-065-Window-Aggregate-Functions-SUM/README.md)
