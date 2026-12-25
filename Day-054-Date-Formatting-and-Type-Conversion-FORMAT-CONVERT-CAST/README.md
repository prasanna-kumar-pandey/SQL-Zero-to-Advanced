# Day 054 · Date Formatting and Type Conversion: FORMAT, CONVERT, CAST

_Row-Level Functions_

## CAST: change the data type (standard SQL)
```sql
CAST(value AS type)       -- CAST('2025-06-01' AS DATE), CAST(Sales AS DECIMAL(10,2)), CAST(42 AS VARCHAR(10))
```

## CONVERT: SQL Server, with a style number for dates
```sql
CONVERT(type, value, style)
CONVERT(VARCHAR(10), OrderDate, 103)  -- 25/02/2025 (British/Indian)
CONVERT(VARCHAR(10), OrderDate, 101)  -- 02/25/2025 (USA)
CONVERT(VARCHAR(10), OrderDate, 23)   -- 2025-02-25 (ISO)
CONVERT(VARCHAR(19), CreatedAt, 120)  -- 2025-02-25 16:10:00
```

## FORMAT: any pattern (slower, SQL Server 2012+)
| Pattern | Gives |
|---------|-------|
| `FORMAT(d, 'dd-MM-yyyy')` | 25-02-2025 |
| `FORMAT(d, 'dd MMM yyyy')` | 25 Feb 2025 |
| `FORMAT(d, 'MMMM')` | February |
| `FORMAT(d, 'ddd')` | Tue |
| `FORMAT(d, 'yyyy-MM')` | 2025-02 |
| `FORMAT(1234567.8, 'N2')` | 1,234,567.80 |
| `FORMAT(0.183, 'P1')` | 18.3 % |
| `FORMAT(55000, 'C', 'en-IN')` | ₹ 55,000.00 |

Date format letters are **case-sensitive**: `MM` month, `mm` minutes, `HH` 24-hour, `hh` 12-hour.

## Safe conversion
`TRY_CAST` / `TRY_CONVERT` return **NULL** instead of an error when the value cannot be converted: `TRY_CAST('abc' AS INT)` → NULL. Great for cleaning raw text data.

| SQL Server | MySQL | PostgreSQL |
|------------|-------|------------|
| `FORMAT(d, 'dd-MM-yyyy')` | `DATE_FORMAT(d, '%d-%m-%Y')` | `TO_CHAR(d, 'DD-MM-YYYY')` |
| `TRY_CAST(x AS INT)` | — (use REGEXP checks) | — (use a CASE with regex) |

## Examples

### Example 1: CAST between types  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    CAST('2025-06-01' AS DATE)          AS TextToDate,
    CAST(55000 AS VARCHAR(10))          AS NumberToText,
    CAST('123' AS INT) + 1              AS TextToNumber,
    CAST(7 AS DECIMAL(10, 2)) / 2       AS DecimalDivision,
    CAST(CreatedAt AS DATE)             AS JustTheDate
FROM Orders
WHERE OrderID = 1001;
```

### Example 2: FORMAT and CONVERT for dates and numbers  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only] FORMAT and CONVERT styles
SELECT
    OrderDate,
    FORMAT(OrderDate, 'dd-MM-yyyy')        AS Indian,
    FORMAT(OrderDate, 'dd MMM yyyy')       AS Readable,
    FORMAT(OrderDate, 'yyyy-MM')           AS YearMonth,
    CONVERT(VARCHAR(10), OrderDate, 103)   AS Style103,
    FORMAT(Sales, 'N0')                    AS SalesWithCommas,
    FORMAT(Sales, 'C', 'en-IN')            AS Rupees
FROM Orders;
```

### Example 3: TRY_CAST for messy text  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    RawValue,
    TRY_CAST(RawValue AS INT)    AS AsInteger,
    TRY_CAST(RawValue AS DATE)   AS AsDate
FROM (VALUES ('42'), ('4.2'), ('abc'), ('2025-02-30'), ('2025-02-28')) AS t(RawValue);
```

## Practice

1. Show each order date as `Tue, 25 Feb 2025`.
2. Show each employee's salary with thousands separators.
3. Convert the text '15/08/2025' (style 103) into a DATE with CONVERT.
4. Which of these convert to INT: '12', ' 12 ', '12a', '1e3'? Test with TRY_CAST.

---

[⬅ Day 053](../Day-053-Date-and-Time-Functions-Getting-Parts-of-a-Date/README.md) · [🏠 Home](../README.md) · [Day 055 ➡](../Day-055-Date-Calculations-DATEADD-DATEDIFF-and-Validation/README.md)
