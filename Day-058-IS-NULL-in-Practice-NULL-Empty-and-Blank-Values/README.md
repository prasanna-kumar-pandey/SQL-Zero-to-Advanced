# Day 058 · IS NULL in Practice: NULL, Empty and Blank Values

_Row-Level Functions_

## Summary of NULL tools
| Task | Tool |
|------|------|
| find missing values | `WHERE col IS NULL` |
| find present values | `WHERE col IS NOT NULL` |
| replace NULL | `ISNULL`, `COALESCE` |
| make a value NULL | `NULLIF` |
| count missing values | `COUNT(*) - COUNT(col)` or `SUM(CASE WHEN col IS NULL THEN 1 ELSE 0 END)` |
| anti joins | `LEFT JOIN ... WHERE right.key IS NULL` |

## A data profiling query
Before analysing any table, check how complete each column is:
```sql
SELECT
    COUNT(*)                          AS Rows,
    COUNT(*) - COUNT(LastName)        AS MissingLastName,
    COUNT(*) - COUNT(Score)           AS MissingScore
FROM Customers;
```

## NULL, empty and blank
- NULL = unknown, `''` = known to be empty, `'  '` = spaces.
- Decide one rule for your data (usually: store NULL) and clean the rest with `NULLIF(TRIM(x), '')`.

## Examples

### Example 1: Missing-value profile of a table  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    COUNT(*)                          AS TotalRows,
    COUNT(*) - COUNT(LastName)        AS MissingLastName,
    COUNT(*) - COUNT(City)            AS MissingCity,
    COUNT(*) - COUNT(Score)           AS MissingScore,
    CAST(100.0 * (COUNT(*) - COUNT(Score)) / COUNT(*) AS DECIMAL(5, 1)) AS PctMissingScore
FROM Customers;
```

### Example 2: Rows with any missing value  ([`example_2.sql`](example_2.sql))

```sql
SELECT *
FROM Customers
WHERE LastName IS NULL OR Score IS NULL;

SELECT OrderID, OrderStatus,
       CASE WHEN ShipDate IS NULL THEN 'not shipped' ELSE 'shipped' END AS ShipState
FROM Orders;
```

### Example 3: NULL, empty and blank side by side  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    Label,
    Val,
    CASE WHEN Val IS NULL THEN 'NULL'
         WHEN Val = '' THEN 'EMPTY'
         WHEN TRIM(Val) = '' THEN 'BLANK'
         ELSE 'VALUE' END                 AS Kind
FROM (VALUES ('a', NULL), ('b', ''), ('c', '   '), ('d', 'Delhi')) AS t(Label, Val);
```

## Practice

1. Profile the Orders table: how many values are missing in each column?
2. List employees who have no manager and no salary information.
3. Convert all blank LastNames to NULL in a copy of Customers.
4. Why is `COUNT(*) - COUNT(col)` the number of NULLs?

---

[⬅ Day 057](../Day-057-NULLIF-Turning-Values-into-NULL/README.md) · [🏠 Home](../README.md) · [Day 059 ➡](../Day-059-CASE-Statement-Conditional-Logic/README.md)
