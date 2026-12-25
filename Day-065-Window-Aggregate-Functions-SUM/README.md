# Day 065 · Window Aggregate Functions: SUM

_Aggregation & Analytical Functions_

## SUM() OVER
| Pattern | Use |
|---------|-----|
| `SUM(x) OVER ()` | grand total on every row → percentage of total |
| `SUM(x) OVER (PARTITION BY g)` | group total → share within group |
| `SUM(x) OVER (ORDER BY d ROWS UNBOUNDED PRECEDING)` | **running (cumulative) total** |
| `SUM(x) OVER (PARTITION BY g ORDER BY d ROWS UNBOUNDED PRECEDING)` | running total restarting per group |
| `SUM(x) OVER (ORDER BY d ROWS BETWEEN 6 PRECEDING AND CURRENT ROW)` | rolling 7-period total |

## Part-to-whole analysis
`100.0 * x / SUM(x) OVER (PARTITION BY g)` shows how much each row contributes to its group: product share of sales, customer share of revenue, department share of salary cost.

Remember `100.0` (a decimal) so integer division does not cut the result to 0.

## Examples

### Example 1: Percentage of total and of group  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    OrderID, ProductID, Sales,
    ROUND(100.0 * Sales / SUM(Sales) OVER (), 2)                         AS PctOfAll,
    ROUND(100.0 * Sales / SUM(Sales) OVER (PARTITION BY ProductID), 2)   AS PctOfProduct
FROM Orders
ORDER BY ProductID;
```

### Example 2: Running totals overall and per customer  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    OrderID, CustomerID, OrderDate, Sales,
    SUM(Sales) OVER (ORDER BY OrderDate ROWS UNBOUNDED PRECEDING)                          AS RunningAll,
    SUM(Sales) OVER (PARTITION BY CustomerID ORDER BY OrderDate ROWS UNBOUNDED PRECEDING)  AS RunningCustomer
FROM Orders
ORDER BY CustomerID, OrderDate;
```

### Example 3: Monthly sales with a cumulative year-to-date total  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    MonthNo,
    MonthSales,
    SUM(MonthSales) OVER (ORDER BY MonthNo ROWS UNBOUNDED PRECEDING) AS YearToDate
FROM (
    SELECT MONTH(OrderDate) AS MonthNo, SUM(Sales) AS MonthSales
    FROM Orders
    GROUP BY MONTH(OrderDate)
) AS m
ORDER BY MonthNo;
```

## Practice

1. Each department's share of the total salary bill.
2. Each employee's share of their department's salary bill.
3. Running total of quantity sold per product, by date.
4. Year-to-date number of orders per month.

---

[⬅ Day 064](../Day-064-Window-Aggregate-Functions-COUNT/README.md) · [🏠 Home](../README.md) · [Day 066 ➡](../Day-066-Window-Aggregate-Functions-AVG/README.md)
