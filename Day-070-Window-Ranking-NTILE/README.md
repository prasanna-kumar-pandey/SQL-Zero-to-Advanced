# Day 070 · Window Ranking: NTILE

_Aggregation & Analytical Functions_

## NTILE(n)
Divides the ordered rows into **n buckets** of (almost) equal size and returns the bucket number 1…n.
- If the rows do not divide evenly, the **first** buckets get one extra row: 10 rows into 3 → 4, 3, 3.
- ORDER BY is required.

## Use cases
| Use | Example |
|-----|---------|
| **segmentation** | split customers into High/Medium/Low thirds by spending |
| **quartiles / deciles** | `NTILE(4)`, `NTILE(10)` |
| **load balancing** | split a big table into n chunks to process in parallel |
| **A/B groups** | assign rows evenly to groups |

## Examples

### Example 1: Splitting orders into buckets  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    OrderID, Sales,
    NTILE(2) OVER (ORDER BY Sales DESC) AS Half,
    NTILE(3) OVER (ORDER BY Sales DESC) AS Third,
    NTILE(4) OVER (ORDER BY Sales DESC) AS Quarter
FROM Orders;
```

### Example 2: Customer segments by total spending  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    CustomerID, TotalSpent,
    CASE NTILE(3) OVER (ORDER BY TotalSpent DESC)
        WHEN 1 THEN 'High value'
        WHEN 2 THEN 'Medium value'
        ELSE 'Low value'
    END AS Segment
FROM (
    SELECT CustomerID, SUM(Sales) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
) AS s;
```

### Example 3: Splitting a table into chunks for batch processing  ([`example_3.sql`](example_3.sql))

```sql
SELECT Chunk, COUNT(*) AS RowsInChunk, MIN(OrderID) AS FromID, MAX(OrderID) AS ToID
FROM (
    SELECT OrderID, NTILE(4) OVER (ORDER BY OrderID) AS Chunk
    FROM Orders
) AS t
GROUP BY Chunk
ORDER BY Chunk;
```

## Practice

1. Split employees into salary quartiles.
2. Label products as Expensive / Average / Cheap thirds.
3. How many rows does each bucket get with 16 orders and NTILE(5)?
4. Assign customers evenly to two marketing groups A and B.

---

[⬅ Day 069](../Day-069-Window-Ranking-RANK-and-DENSE-RANK/README.md) · [🏠 Home](../README.md) · [Day 071 ➡](../Day-071-Window-Ranking-CUME-DIST-and-PERCENT-RANK/README.md)
