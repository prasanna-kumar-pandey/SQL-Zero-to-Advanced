# Day 051 · More String Functions: REVERSE, REPLICATE, STRING_AGG, STRING_SPLIT

_Row-Level Functions_

## Other useful string functions
| Function | Does | Example → result |
|----------|------|------------------|
| `REVERSE(text)` | reverses | `REVERSE('ABC')` → `CBA` |
| `REPLICATE(text, n)` | repeats | `REPLICATE('*', 5)` → `*****` (MySQL/PG: `REPEAT`) |
| `SPACE(n)` | n spaces | |
| `STUFF(text, start, len, new)` | deletes `len` characters at `start` and inserts `new` | `STUFF('2025', 3, 2, '30')` → `2030` |
| `STRING_AGG(col, sep)` | joins the values of many rows into one text (aggregate, 2017+) | `'Aarav, Priya, ...'` |
| `STRING_SPLIT(text, sep)` | splits a text into rows (table function, 2016+) | `'a,b,c'` → 3 rows |
| `ASCII`, `CHAR`, `UNICODE`, `NCHAR` | character ↔ code | `ASCII('A')` → 65 |
| `FORMAT` | formats numbers and dates as text | Day 54 |
| `QUOTENAME` | adds brackets: `[name]` | dynamic SQL |

`STRING_AGG` with ordering: `STRING_AGG(FirstName, ', ') WITHIN GROUP (ORDER BY FirstName)`. MySQL: `GROUP_CONCAT`; PostgreSQL: `STRING_AGG(name, ', ' ORDER BY name)`.

Padding numbers with zeros: `RIGHT(CONCAT('00000', 42), 5)` → `00042`.

## Examples

### Example 1: REVERSE, REPLICATE and padding  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    FirstName,
    REVERSE(FirstName)                         AS Reversed,
    REPLICATE('*', LEN(FirstName))             AS Stars,
    RIGHT(CONCAT('00000', CustomerID), 5)      AS PaddedID
FROM Customers;
```

### Example 2: STRING_AGG: many rows into one text  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    Country,
    COUNT(*)                     AS Customers,
    STRING_AGG(FirstName, ', ')  AS Names
FROM Customers
GROUP BY Country;
```

### Example 3: STRING_SPLIT and STUFF  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
SELECT value AS Skill
FROM STRING_SPLIT('SQL,Python,MATLAB,Power BI', ',');

SELECT STUFF('9876543210', 3, 6, '******') AS Masked;
SELECT STRING_AGG(FirstName, ', ') WITHIN GROUP (ORDER BY FirstName) AS SortedNames FROM Employees;
```

## Practice

1. List each department with the names of its employees in one text.
2. Show a bar of `#` characters for each product: one `#` per 5,000 rupees of price.
3. Is "Neha" spelled the same backwards? Write a palindrome check.
4. Pad every OrderID to 8 digits with leading zeros.

---

[⬅ Day 050](../Day-050-String-Functions-LEN-LEFT-RIGHT-SUBSTRING-and-CHARINDEX/README.md) · [🏠 Home](../README.md) · [Day 052 ➡](../Day-052-Numeric-Functions-ROUND-ABS-and-Friends/README.md)
