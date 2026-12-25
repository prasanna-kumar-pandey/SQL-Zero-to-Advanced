# Day 067 · Window Aggregate Functions: MIN and MAX

_Aggregation & Analytical Functions_

## MIN() / MAX() OVER
| Pattern | Use |
|---------|-----|
| `MAX(x) OVER ()` | the highest value on every row → distance from the best |
| `MIN(x) OVER (PARTITION BY g)` | the lowest in the group |
| `x - MIN(x) OVER (...)` | deviation from the minimum |
| `MAX(x) OVER (ORDER BY d ROWS UNBOUNDED PRECEDING)` | running maximum (record so far) |

## Use cases
- Find rows that **are** the group's highest/lowest: `WHERE x = MAX(x) OVER (PARTITION BY g)` (inside a subquery).
- **Deviation analysis**: how far each value is from the extremes.
- **Normalisation**: `(x - MIN) / (MAX - MIN)` scales values to 0–1 (feature scaling in ML).
- Records: highest temperature so far, peak load so far.

## Examples

### Example 1: Highest and lowest per group  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    FirstName, Department, Salary,
    MAX(Salary) OVER (PARTITION BY Department) AS DeptMax,
    MIN(Salary) OVER (PARTITION BY Department) AS DeptMin,
    MAX(Salary) OVER () - Salary               AS GapToTopEarner
FROM Employees
ORDER BY Department;
```

### Example 2: Rows that are the maximum of their group  ([`example_2.sql`](example_2.sql))

```sql
SELECT *
FROM (
    SELECT OrderID, CustomerID, Sales,
           MAX(Sales) OVER (PARTITION BY CustomerID) AS CustomerMax
    FROM Orders
) AS t
WHERE Sales = CustomerMax
ORDER BY CustomerID;
```

### Example 3: Min-max scaling and running maximum  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    ProductName, Price,
    ROUND(1.0 * (Price - MIN(Price) OVER ()) / (MAX(Price) OVER () - MIN(Price) OVER ()), 3) AS ScaledPrice
FROM Products
ORDER BY Price;

SELECT OrderID, OrderDate, Sales,
       MAX(Sales) OVER (ORDER BY OrderDate ROWS UNBOUNDED PRECEDING) AS BiggestSaleSoFar
FROM Orders;
```

## Practice

1. Each customer's first and last order date on every order row.
2. The cheapest product of each category (window + subquery).
3. Scale customer scores to 0–1.
4. Show how far each order's sales are from the month's best order.

---

[⬅ Day 066](../Day-066-Window-Aggregate-Functions-AVG/README.md) · [🏠 Home](../README.md) · [Day 068 ➡](../Day-068-Window-Ranking-ROW-NUMBER/README.md)
