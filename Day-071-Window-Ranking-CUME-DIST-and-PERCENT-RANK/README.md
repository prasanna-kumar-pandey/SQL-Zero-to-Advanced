# Day 071 · Window Ranking: CUME_DIST and PERCENT_RANK

_Aggregation & Analytical Functions_

## Relative position as a fraction
| Function | Formula | Range |
|----------|---------|-------|
| `CUME_DIST()` | (rows with value ≤ current) / total rows | (0, 1] |
| `PERCENT_RANK()` | (rank − 1) / (total rows − 1) | [0, 1] |

- Both need ORDER BY.
- Ties get the same value.
- Read them as percentiles: `CUME_DIST = 0.25` → this row is in the lowest 25 %.

## Use cases
- "Is this product in the **top 20 %** by price?" → `CUME_DIST() OVER (ORDER BY Price DESC) <= 0.2`.
- Percentile ranks of students or employees.
- Related: `PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY x) OVER ()` gives the **median** (SQL Server).

## Examples

### Example 1: CUME_DIST and PERCENT_RANK side by side  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    ProductName, Price,
    ROUND(CUME_DIST()    OVER (ORDER BY Price), 3) AS CumeDist,
    ROUND(PERCENT_RANK() OVER (ORDER BY Price), 3) AS PctRank
FROM Products
ORDER BY Price;
```

### Example 2: Top 40 % of products by price  ([`example_2.sql`](example_2.sql))

```sql
SELECT ProductName, Price, CumeDist
FROM (
    SELECT ProductName, Price, CUME_DIST() OVER (ORDER BY Price DESC) AS CumeDist
    FROM Products
) AS t
WHERE CumeDist <= 0.4;
```

### Example 3: Percentile rank of employees and the median salary  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    FirstName, Salary,
    CONCAT(CAST(ROUND(100 * PERCENT_RANK() OVER (ORDER BY Salary), 0) AS INT), ' %') AS Percentile
FROM Employees
ORDER BY Salary;
-- [SQL Server] median: SELECT DISTINCT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY Salary) OVER () FROM Employees;
```

## Practice

1. Customers in the top 30 % by score.
2. Each order's percent rank by sales within its status.
3. Explain why the most expensive product has CUME_DIST = 1.
4. Find the median product price.

---

[⬅ Day 070](../Day-070-Window-Ranking-NTILE/README.md) · [🏠 Home](../README.md) · [Day 072 ➡](../Day-072-Window-Value-Functions-LAG-and-LEAD/README.md)
