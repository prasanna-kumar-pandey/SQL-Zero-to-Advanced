# Day 031 · Filtering NULLs: IS NULL and IS NOT NULL

_Filtering Data_

## NULL is not a value, it is "unknown"
- `= NULL`, `<> NULL`, `> NULL` are never TRUE.
- Use **`IS NULL`** and **`IS NOT NULL`**.

```sql
WHERE LastName IS NULL        -- rows with no last name
WHERE ShipDate IS NOT NULL    -- orders that have shipped
```

## NULL vs empty vs blank
| Value | What it is | Test |
|-------|-----------|------|
| `NULL` | no value at all | `col IS NULL` |
| `''` | an empty text (length 0) | `col = ''` |
| `'  '` | spaces only | `TRIM(col) = ''` |
Clean data usually stores "unknown" as NULL only. To catch all three: `WHERE NULLIF(TRIM(col), '') IS NULL`.

## Where else NULL matters
- Aggregates ignore NULLs (`AVG(Score)` divides by the number of non-NULL scores).
- `COUNT(col)` skips NULLs; `COUNT(*)` counts all rows.
- In joins NULL never matches NULL.
- NULL functions (`ISNULL`, `COALESCE`, `NULLIF`) are on Days 56–58.

## Examples

### Example 1: Find missing values  ([`example_1.sql`](example_1.sql))

```sql
SELECT FirstName, LastName FROM Customers WHERE LastName IS NULL;
SELECT FirstName, Score FROM Customers WHERE Score IS NULL;
SELECT OrderID, OrderStatus FROM Orders WHERE ShipDate IS NULL;
```

### Example 2: The wrong way returns nothing  ([`example_2.sql`](example_2.sql))

```sql
SELECT FirstName FROM Customers WHERE Score = NULL;        -- 0 rows, always
SELECT FirstName FROM Customers WHERE Score IS NULL;       -- correct
SELECT FirstName FROM Customers WHERE Score IS NOT NULL;   -- the other 8
```

### Example 3: How NULLs change counts and averages  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    COUNT(*)      AS AllCustomers,      -- 10
    COUNT(Score)  AS WithScore,         -- 8 (NULLs skipped)
    AVG(Score)    AS AvgOfKnownScores,  -- divides by 8
    SUM(Score) / COUNT(*) AS AvgTreatingNullAsZero
FROM Customers;
```

## Practice

1. Employees without a manager.
2. Orders that are not yet shipped and not cancelled.
3. How many customers have a last name?
4. Explain the two different averages in example 3.

---

[⬅ Day 030](../Day-030-LIKE-and-Wildcards-Searching-Text-Patterns/README.md) · [🏠 Home](../README.md) · [Day 032 ➡](../Day-032-Complex-Filters-Combining-Everything/README.md)
