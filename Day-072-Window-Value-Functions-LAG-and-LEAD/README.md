# Day 072 · Window Value Functions: LAG and LEAD

_Aggregation & Analytical Functions_

## Looking at neighbouring rows
| Function | Returns |
|----------|---------|
| `LAG(col, n, default)` | the value **n rows before** (default n = 1) |
| `LEAD(col, n, default)` | the value **n rows after** |
The third argument replaces the NULL you get at the edges.

```sql
LAG(Sales) OVER (ORDER BY MonthNo)                       -- previous month's sales
LEAD(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate)  -- this customer's next order
```

## Use cases
| Analysis | How |
|----------|-----|
| **month-over-month change** | `Sales - LAG(Sales) OVER (ORDER BY Month)` |
| **growth %** | `100.0 * (Sales - LAG(Sales)) / LAG(Sales)` |
| **time between events** | `DATEDIFF(day, LAG(OrderDate) OVER (...), OrderDate)` → customer retention, average days between purchases |
| **detect changes** | `CASE WHEN Status <> LAG(Status) OVER (...) THEN 'changed' END` |
| **meter reading consumption** | `Reading - LAG(Reading)` |

## Examples

### Example 1: Month-over-month change  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    MonthNo,
    MonthSales,
    LAG(MonthSales) OVER (ORDER BY MonthNo)                         AS PrevMonth,
    MonthSales - LAG(MonthSales) OVER (ORDER BY MonthNo)            AS Change,
    ROUND(100.0 * (MonthSales - LAG(MonthSales) OVER (ORDER BY MonthNo))
          / LAG(MonthSales) OVER (ORDER BY MonthNo), 1)             AS ChangePct
FROM (
    SELECT MONTH(OrderDate) AS MonthNo, SUM(Sales) AS MonthSales
    FROM Orders GROUP BY MONTH(OrderDate)
) AS m
ORDER BY MonthNo;
```

### Example 2: Days between a customer's orders  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    CustomerID, OrderID, OrderDate,
    LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate)  AS PrevOrder,
    DATEDIFF(day, LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate), OrderDate) AS DaysSincePrev,
    LEAD(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS NextOrder
FROM Orders
ORDER BY CustomerID, OrderDate;
```

### Example 3: Electricity consumption from cumulative meter readings  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    ReadingDate,
    MeterReading,
    MeterReading - LAG(MeterReading, 1, MeterReading) OVER (ORDER BY ReadingDate) AS UnitsUsed
FROM (VALUES ('2025-01-01', 10450), ('2025-02-01', 10712), ('2025-03-01', 10955),
             ('2025-04-01', 11290), ('2025-05-01', 11745)) AS m(ReadingDate, MeterReading);
```

## Practice

1. For each customer, the average number of days between orders.
2. Compare each order's sales with the next order's sales of the same product.
3. Find orders where the status differs from the previous order of the same customer.
4. What does `LAG(x, 2, 0)` return on the first two rows?

---

[⬅ Day 071](../Day-071-Window-Ranking-CUME-DIST-and-PERCENT-RANK/README.md) · [🏠 Home](../README.md) · [Day 073 ➡](../Day-073-Window-Value-Functions-FIRST-VALUE-and-LAST-VALUE/README.md)
