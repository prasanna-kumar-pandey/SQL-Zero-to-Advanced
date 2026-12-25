# Day 047 · Introduction to SQL Functions

_Row-Level Functions_

## What is a function?
A **function** takes input values, does something, and returns a value: `UPPER('delhi')` → `'DELHI'`.

## Two families
| Family | Works on | Returns | Examples |
|--------|----------|---------|----------|
| **Single-row (row-level)** functions | one value per row | one value per row | `UPPER`, `ROUND`, `YEAR`, `ISNULL` |
| **Multi-row** functions | many rows | one value per group | aggregates `SUM`, `AVG` (and window functions) |

Single-row function groups (this phase):
- **String**: `CONCAT`, `UPPER`, `LOWER`, `TRIM`, `REPLACE`, `LEN`, `LEFT`, `RIGHT`, `SUBSTRING` …
- **Numeric**: `ROUND`, `ABS`, `CEILING`, `FLOOR`, `POWER` …
- **Date & time**: `GETDATE`, `YEAR`, `DATEPART`, `DATEADD`, `DATEDIFF`, `FORMAT` …
- **NULL**: `ISNULL`, `COALESCE`, `NULLIF`
- **Conditional**: `CASE`, `IIF`

## Where functions can be used
In `SELECT` (to show), `WHERE` (to filter), `ORDER BY` (to sort), `GROUP BY` (to group), `JOIN ... ON`, and inside other functions (**nesting**, evaluated from the inside out):
```sql
SELECT UPPER(LEFT(TRIM(FirstName), 3))     -- trim, then first 3 letters, then upper case
```

## Examples

### Example 1: Functions in different clauses  ([`example_1.sql`](example_1.sql))

```sql
SELECT UPPER(FirstName) AS NameUpper, LEN(FirstName) AS NameLength
FROM Customers
WHERE LEN(FirstName) > 4
ORDER BY LEN(FirstName) DESC;
```

### Example 2: Nesting functions  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    FirstName,
    LEFT(FirstName, 3)                 AS First3,
    UPPER(LEFT(FirstName, 3))          AS First3Upper,
    LOWER(REVERSE(FirstName))          AS ReversedLower
FROM Customers;
```

### Example 3: Single-row vs multi-row functions  ([`example_3.sql`](example_3.sql))

```sql
SELECT FirstName, LEN(FirstName) AS Letters FROM Customers;     -- one result per row
SELECT SUM(LEN(FirstName)) AS TotalLetters FROM Customers;     -- one result for all rows
```

## Practice

1. Is `MAX` a single-row or multi-row function? And `ROUND`?
2. Show each product name in upper case with its length.
3. Group customers by the first letter of their name and count them.
4. Write a nested function that returns the last two letters of each city in upper case.

---

[⬅ Day 046](../Day-046-INTERSECT-and-Set-Operator-Use-Cases/README.md) · [🏠 Home](../README.md) · [Day 048 ➡](../Day-048-String-Functions-CONCAT-UPPER-LOWER/README.md)
