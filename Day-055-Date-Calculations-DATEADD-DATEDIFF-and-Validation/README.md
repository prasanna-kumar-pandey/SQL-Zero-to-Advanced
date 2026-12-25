# Day 055 · Date Calculations: DATEADD, DATEDIFF and Validation

_Row-Level Functions_

## Adding to dates
`DATEADD(part, number, date)`:
```sql
DATEADD(day, 7, OrderDate)      -- one week later
DATEADD(month, -1, GETDATE())   -- one month ago
DATEADD(year, 1, JoinDate)      -- first anniversary
```

## Differences between dates
`DATEDIFF(part, start, end)` counts **boundaries crossed**:
```sql
DATEDIFF(day, OrderDate, ShipDate)       -- shipping days
DATEDIFF(year, BirthDate, GETDATE())     -- approximate age
```
- ⚠️ `DATEDIFF(year, '2024-12-31', '2025-01-01')` = 1 although only one day passed. For an exact age, also check whether the birthday has happened this year.
- `DATEDIFF(month, ...)` similarly counts month boundaries.

## Building and checking dates
| Function | Does |
|----------|------|
| `DATEFROMPARTS(y, m, d)` | builds a date |
| `DATETIMEFROMPARTS(...)` | builds a date-time |
| `ISDATE(text)` | 1 if the text is a valid date |
| `TRY_CAST(text AS DATE)` | NULL if invalid |

| SQL Server | MySQL | PostgreSQL |
|------------|-------|------------|
| `DATEADD(day, 7, d)` | `DATE_ADD(d, INTERVAL 7 DAY)` | `d + INTERVAL '7 days'` |
| `DATEDIFF(day, a, b)` | `DATEDIFF(b, a)` | `b - a` (for DATEs) |
| `DATEFROMPARTS(2025,1,1)` | `MAKEDATE`/`STR_TO_DATE` | `MAKE_DATE(2025,1,1)` |

## Examples

### Example 1: Shipping time and due dates  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    OrderID,
    OrderDate,
    ShipDate,
    DATEDIFF(day, OrderDate, ShipDate)    AS DaysToShip,
    DATEADD(day, 30, OrderDate)           AS PaymentDue,
    DATEADD(month, 12, OrderDate)         AS WarrantyEnd
FROM Orders;

SELECT AVG(DATEDIFF(day, OrderDate, ShipDate)) AS AvgDaysToShip
FROM Orders
WHERE ShipDate IS NOT NULL;
```

### Example 2: Ages of employees  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    FirstName,
    BirthDate,
    DATEDIFF(year, BirthDate, '2025-12-31') AS AgeAtYearEnd,
    DATEDIFF(year, BirthDate, '2025-06-30')
      - CASE WHEN DATEADD(year, DATEDIFF(year, BirthDate, '2025-06-30'), BirthDate) > '2025-06-30'
             THEN 1 ELSE 0 END             AS ExactAgeOn30June
FROM Employees;
```

### Example 3: Building dates and finding gaps between orders  ([`example_3.sql`](example_3.sql))

```sql
SELECT DATEFROMPARTS(2025, 8, 15) AS IndependenceDay;
SELECT EOMONTH(DATEFROMPARTS(2028, 2, 1)) AS LeapFebEnd;

-- Days since each customer joined until their first order
SELECT c.FirstName, c.JoinDate, MIN(o.OrderDate) AS FirstOrder,
       DATEDIFF(day, c.JoinDate, MIN(o.OrderDate)) AS DaysToFirstOrder
FROM Customers AS c
JOIN Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.FirstName, c.JoinDate;
```

## Practice

1. Orders that took more than 5 days to ship.
2. Each customer's membership length in months at 2025-06-30.
3. The date 90 days after the last order.
4. Why is `DATEDIFF(year, ...)` not always the exact age?

---

[⬅ Day 054](../Day-054-Date-Formatting-and-Type-Conversion-FORMAT-CONVERT-CAST/README.md) · [🏠 Home](../README.md) · [Day 056 ➡](../Day-056-NULL-Functions-ISNULL-and-COALESCE/README.md)
