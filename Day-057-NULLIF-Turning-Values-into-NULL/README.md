# Day 057 · NULLIF: Turning Values into NULL

_Row-Level Functions_

## NULLIF(a, b)
Returns **NULL if a = b**, otherwise returns a.
```sql
NULLIF(Quantity, 0)      -- 0 becomes NULL
NULLIF(TRIM(City), '')   -- empty text becomes NULL
```

## Main uses
1. **Avoid division by zero**: `Sales / NULLIF(Quantity, 0)` returns NULL instead of the error *"Divide by zero error encountered"*.
2. **Clean placeholder values**: `NULLIF(Phone, 'N/A')`, `NULLIF(Score, -1)`.
3. **Treat empty strings as missing** so COALESCE and COUNT work correctly.

Combine with COALESCE: `COALESCE(NULLIF(TRIM(City), ''), 'Unknown')`.

## Examples

### Example 1: Safe division  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    Revenue, Units,
    Revenue / NULLIF(Units, 0)       AS RevenuePerUnit       -- NULL instead of an error
FROM (VALUES (1000, 4), (500, 0), (900, 3)) AS t(Revenue, Units);
```

### Example 2: Cleaning placeholder and empty values  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    RawCity,
    NULLIF(TRIM(RawCity), '')                              AS CleanCity,
    COALESCE(NULLIF(NULLIF(TRIM(RawCity), ''), 'N/A'), 'Unknown') AS FinalCity
FROM (VALUES ('Delhi'), (''), ('   '), ('N/A'), (NULL)) AS t(RawCity);
```

### Example 3: Percent change without dividing by zero  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    p.ProductName,
    a.Sales                                                   AS Sales2024,
    o.Sales                                                   AS Sales2025,
    ROUND(100.0 * (o.Sales - a.Sales) / NULLIF(a.Sales, 0), 1) AS ChangePct
FROM Products AS p
LEFT JOIN (SELECT ProductID, SUM(Sales) AS Sales FROM OrdersArchive GROUP BY ProductID) AS a ON p.ProductID = a.ProductID
LEFT JOIN (SELECT ProductID, SUM(Sales) AS Sales FROM Orders GROUP BY ProductID) AS o ON p.ProductID = o.ProductID;
```

## Practice

1. Show Sales / Quantity safely for every order.
2. Count customers whose Score is a real value, treating 0 as unknown.
3. What does `NULLIF(5, 5)` return? And `NULLIF(5, NULL)`?
4. Clean a column where missing values were stored as '-', '' and 'NA'.

---

[⬅ Day 056](../Day-056-NULL-Functions-ISNULL-and-COALESCE/README.md) · [🏠 Home](../README.md) · [Day 058 ➡](../Day-058-IS-NULL-in-Practice-NULL-Empty-and-Blank-Values/README.md)
