# Day 056 · NULL Functions: ISNULL and COALESCE

_Row-Level Functions_

## Replacing NULLs
| Function | Does | Standard? |
|----------|------|-----------|
| `ISNULL(value, replacement)` | if value is NULL, return replacement | SQL Server only (MySQL `IFNULL`) |
| `COALESCE(v1, v2, v3, …)` | returns the **first non-NULL** value | standard, everywhere |

```sql
ISNULL(Score, 0)
COALESCE(ShipDate, OrderDate)                 -- fall back to another column
COALESCE(Mobile, Phone, Email, 'no contact')  -- first available contact
```
- `COALESCE` takes any number of values: prefer it for portability.
- `ISNULL`'s result type is the type of the **first** argument (can cut text); COALESCE uses the "highest" type.

## Where NULL handling matters
| Situation | Problem | Fix |
|-----------|---------|-----|
| arithmetic | `Score + 10` = NULL | `ISNULL(Score, 0) + 10` |
| string building | `+` gives NULL | `CONCAT` or `COALESCE(LastName, '')` |
| aggregates | `AVG` ignores NULLs | decide: `AVG(COALESCE(Score, 0))`? |
| joins | NULL keys never match | replace NULLs with a default on both sides |
| sorting | NULLs first | `ORDER BY CASE WHEN x IS NULL THEN 1 ELSE 0 END, x` |
| reports | blank cells | `COALESCE(col, 'n/a')` |

## Examples

### Example 1: Default values for missing data  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    FirstName,
    LastName,
    ISNULL(LastName, '-')            AS LastNameOrDash,
    COALESCE(Score, 0)               AS ScoreOrZero,
    COALESCE(Score, 0) + 50          AS BonusScore
FROM Customers;
```

### Example 2: COALESCE with several fallbacks  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    OrderID,
    ShipDate,
    COALESCE(ShipDate, DATEADD(day, 5, OrderDate)) AS ExpectedShipDate,
    COALESCE(ShipCity, 'Unknown')                 AS City
FROM Orders;
```

### Example 3: NULLs change averages and sort order  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    AVG(Score)                  AS AvgIgnoringNulls,
    AVG(COALESCE(Score, 0))     AS AvgNullAsZero
FROM Customers;

-- Customers by score with the NULL scores at the END
SELECT FirstName, Score
FROM Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score;
```

## Practice

1. Show each employee's ManagerID, or 'Top boss' when it is NULL (careful with types).
2. Full names that work for Sara: `CONCAT(FirstName, ' ', COALESCE(LastName, ''))`.
3. Sort orders by ShipDate with unshipped orders last.
4. Explain why ISNULL can cut text when the first argument is VARCHAR(5).

---

[⬅ Day 055](../Day-055-Date-Calculations-DATEADD-DATEDIFF-and-Validation/README.md) · [🏠 Home](../README.md) · [Day 057 ➡](../Day-057-NULLIF-Turning-Values-into-NULL/README.md)
