# Day 069 · Window Ranking: RANK and DENSE_RANK

_Aggregation & Analytical Functions_

## Three ways to rank
For the scores 100, 90, 90, 80:
| Function | Result | Ties |
|----------|--------|------|
| `ROW_NUMBER()` | 1, 2, 3, 4 | different numbers |
| `RANK()` | 1, 2, 2, **4** | same rank, then a **gap** |
| `DENSE_RANK()` | 1, 2, 2, **3** | same rank, **no gap** |

- Olympics-style ranking (two golds, no silver): `RANK`.
- "Top 3 distinct salary levels": `DENSE_RANK`.
- Exactly N rows: `ROW_NUMBER`.

Classic interview question: **the Nth highest salary** → `DENSE_RANK() OVER (ORDER BY Salary DESC) = N`.

## Examples

### Example 1: The three ranking functions side by side  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    OrderID, Sales,
    ROW_NUMBER() OVER (ORDER BY Sales DESC) AS RowNum,
    RANK()       OVER (ORDER BY Sales DESC) AS RankWithGaps,
    DENSE_RANK() OVER (ORDER BY Sales DESC) AS DenseRank
FROM Orders
ORDER BY Sales DESC;
```

### Example 2: Ranking inside groups  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    ProductName, Category, Price,
    RANK() OVER (PARTITION BY Category ORDER BY Price DESC) AS RankInCategory
FROM Products
ORDER BY Category, RankInCategory;
```

### Example 3: The Nth highest salary  ([`example_3.sql`](example_3.sql))

```sql
-- Second highest salary (works even with ties)
SELECT DISTINCT Salary
FROM (
    SELECT Salary, DENSE_RANK() OVER (ORDER BY Salary DESC) AS dr
    FROM Employees
) AS t
WHERE dr = 2;
```

## Practice

1. Rank customers by score (NULL scores: where do they appear?).
2. Rank sales persons by their total sales.
3. Find the 3rd most expensive product.
4. When would RANK and DENSE_RANK give the same result?

---

[⬅ Day 068](../Day-068-Window-Ranking-ROW-NUMBER/README.md) · [🏠 Home](../README.md) · [Day 070 ➡](../Day-070-Window-Ranking-NTILE/README.md)
