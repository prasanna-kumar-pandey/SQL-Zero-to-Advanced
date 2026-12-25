# Day 061 · Aggregate Functions: COUNT, SUM, AVG, MIN, MAX

_Aggregation & Analytical Functions_

## The five aggregates
| Function | Returns | NULLs |
|----------|---------|-------|
| `COUNT(*)` | number of rows | counts them |
| `COUNT(col)` | number of non-NULL values | ignores them |
| `COUNT(DISTINCT col)` | number of different non-NULL values | ignores them |
| `SUM(col)` | total | ignores them |
| `AVG(col)` | average = SUM / COUNT(col) | ignores them |
| `MIN(col)` / `MAX(col)` | smallest / largest (numbers, text, dates) | ignores them |

- Without GROUP BY, the aggregate summarises the **whole table** into **one row**.
- With GROUP BY, **one row per group** (Day 10).
- On an empty set: `COUNT` returns 0, the others return NULL.
- `AVG` of an INT column returns an INT in SQL Server: use `AVG(col * 1.0)`.
- Other aggregates: `STDEV`, `VAR`, `STRING_AGG`, `APPROX_COUNT_DISTINCT`.

## Aggregates can't be nested or used in WHERE
`SUM(MAX(x))` is an error; use a subquery. Filter aggregates with HAVING.

## Examples

### Example 1: Whole-table summary  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    COUNT(*)            AS TotalOrders,
    SUM(Sales)          AS TotalSales,
    AVG(Sales)          AS AvgSale,
    MIN(Sales)          AS SmallestSale,
    MAX(Sales)          AS BiggestSale,
    MIN(OrderDate)      AS FirstOrder,
    MAX(OrderDate)      AS LastOrder
FROM Orders;
```

### Example 2: COUNT variations and NULLs  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    COUNT(*)                     AS AllRows,
    COUNT(ShipDate)              AS Shipped,
    COUNT(DISTINCT ShipCity)     AS Cities,
    COUNT(DISTINCT CustomerID)   AS Customers
FROM Orders;

SELECT AVG(Score) AS IntAvg, AVG(Score * 1.0) AS DecimalAvg, MIN(FirstName) AS FirstAlphabetically
FROM Customers;
```

### Example 3: Aggregates per group with conditions  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    c.Country,
    COUNT(o.OrderID)             AS Orders,
    SUM(o.Sales)                 AS TotalSales,
    AVG(o.Sales * 1.0)           AS AvgOrderValue,
    MAX(o.OrderDate)             AS LatestOrder
FROM Customers AS c
JOIN Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.Country
HAVING SUM(o.Sales) > 50000
ORDER BY TotalSales DESC;
```

## Practice

1. Total and average salary of all employees.
2. The number of different products each customer bought.
3. The earliest and latest JoinDate per country.
4. What does `SELECT SUM(Sales) FROM Orders WHERE 1 = 0` return? And COUNT?

---

[⬅ Day 060](../Day-060-CASE-Use-Cases-Conditional-Aggregation-and-Data-Cleaning/README.md) · [🏠 Home](../README.md) · [Day 062 ➡](../Day-062-Window-Functions-Basics-OVER-and-Why-We-Need-Them/README.md)
