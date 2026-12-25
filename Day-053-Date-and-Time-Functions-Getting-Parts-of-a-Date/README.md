# Day 053 · Date and Time Functions: Getting Parts of a Date

_Row-Level Functions_

## The current date and time
| Function | Returns |
|----------|---------|
| `GETDATE()` | current date and time (DATETIME) |
| `SYSDATETIME()` | more precise (DATETIME2) |
| `CAST(GETDATE() AS DATE)` | today, without time |
MySQL: `NOW()`, `CURDATE()`; PostgreSQL: `NOW()`, `CURRENT_DATE`.

## Extracting parts
| Function | Returns | For 2025-02-25 16:10:00 |
|----------|---------|--------------------------|
| `YEAR(d)`, `MONTH(d)`, `DAY(d)` | number | 2025, 2, 25 |
| `DATEPART(part, d)` | number of any part | `DATEPART(quarter, d)` → 1, `DATEPART(weekday, d)` → 3, `DATEPART(hour, d)` → 16 |
| `DATENAME(part, d)` | **text** name | `DATENAME(month, d)` → 'February', `DATENAME(weekday, d)` → 'Tuesday' |
| `DATETRUNC(part, d)` | the date cut to the start of the part (2022+) | `DATETRUNC(month, d)` → 2025-02-01 00:00 |
| `EOMONTH(d)` | last day of the month | 2025-02-28 |

Parts: `year, quarter, month, dayofyear, day, week, weekday, hour, minute, second, millisecond`.

Typical uses: group sales **by year/month**, filter **weekends**, find **month-end**.

| SQL Server | MySQL | PostgreSQL |
|------------|-------|------------|
| `DATEPART(month, d)` | `MONTH(d)` / `EXTRACT(MONTH FROM d)` | `EXTRACT(MONTH FROM d)` |
| `DATENAME(month, d)` | `MONTHNAME(d)` | `TO_CHAR(d, 'Month')` |
| `DATETRUNC(month, d)` | `DATE_FORMAT(d, '%Y-%m-01')` | `DATE_TRUNC('month', d)` |
| `EOMONTH(d)` | `LAST_DAY(d)` | `(DATE_TRUNC('month', d) + INTERVAL '1 month - 1 day')::date` |

## Examples

### Example 1: Parts of the order date  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    OrderID,
    OrderDate,
    YEAR(OrderDate)               AS OrderYear,
    MONTH(OrderDate)              AS OrderMonth,
    DAY(OrderDate)                AS OrderDay,
    DATEPART(quarter, OrderDate)  AS OrderQuarter,
    DATENAME(month, OrderDate)    AS MonthName,
    EOMONTH(OrderDate)            AS MonthEnd
FROM Orders;
```

### Example 2: Grouping by month and quarter  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    DATEPART(quarter, OrderDate) AS Qtr,
    COUNT(*)                     AS Orders,
    SUM(Sales)                   AS TotalSales
FROM Orders
GROUP BY DATEPART(quarter, OrderDate)
ORDER BY Qtr;

SELECT DATETRUNC(month, OrderDate) AS MonthStart, SUM(Sales) AS TotalSales
FROM Orders
GROUP BY DATETRUNC(month, OrderDate)
ORDER BY MonthStart;
```

### Example 3: Today, time parts and weekdays  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only] GETDATE/weekday names depend on the server
SELECT GETDATE() AS Now, CAST(GETDATE() AS DATE) AS Today, SYSDATETIME() AS PreciseNow;
SELECT OrderID, CreatedAt,
       DATEPART(hour, CreatedAt)    AS HourCreated,
       DATENAME(weekday, OrderDate) AS DayName
FROM Orders
WHERE DATENAME(weekday, OrderDate) IN ('Saturday', 'Sunday');
```

## Practice

1. How many customers joined in each year?
2. Show orders created after 6 pm.
3. Total sales per month name (January, February …) in calendar order.
4. Which orders were placed in the last week of a month? (Hint: `DAY(EOMONTH(d)) - DAY(d) < 7`.)

---

[⬅ Day 052](../Day-052-Numeric-Functions-ROUND-ABS-and-Friends/README.md) · [🏠 Home](../README.md) · [Day 054 ➡](../Day-054-Date-Formatting-and-Type-Conversion-FORMAT-CONVERT-CAST/README.md)
