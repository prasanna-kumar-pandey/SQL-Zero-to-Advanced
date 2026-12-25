# Day 048 · String Functions: CONCAT, UPPER, LOWER

_Row-Level Functions_

## CONCAT
Joins texts together: `CONCAT(FirstName, ' ', LastName)`.
- `CONCAT` treats NULL as an empty string, so a missing last name does not make the whole result NULL.
- SQL Server also allows `+` for text (`FirstName + ' ' + LastName`), but **NULL + text = NULL**, and numbers must be converted first. Prefer `CONCAT`.
- `CONCAT_WS(separator, a, b, c)` puts a separator between values and **skips NULLs** (SQL Server 2017+, MySQL, PostgreSQL).
- PostgreSQL also uses `||`.

## UPPER and LOWER
`UPPER(text)` → capital letters, `LOWER(text)` → small letters. Used to **standardise** data (emails, codes) and for case-insensitive comparisons in case-sensitive databases.

Proper case ("first letter capital"): no built-in in SQL Server; combine `UPPER(LEFT(x,1))` and `LOWER(SUBSTRING(x,2,LEN(x)))` (PostgreSQL has `INITCAP`).

## Examples

### Example 1: Building full names and labels  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    FirstName,
    LastName,
    CONCAT(FirstName, ' ', LastName)            AS FullName,
    CONCAT(FirstName, ' (', Country, ')')       AS Label,
    CONCAT_WS(', ', City, Country)              AS Location
FROM Customers;
```

### Example 2: CONCAT vs + with NULLs  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only] the + operator on text
SELECT
    FirstName,
    FirstName + ' ' + LastName             AS WithPlus,      -- NULL for Sara
    CONCAT(FirstName, ' ', LastName)       AS WithConcat,    -- 'Sara '
    'Score: ' + CAST(Score AS VARCHAR(10)) AS NumberNeedsCast
FROM Customers;
```

### Example 3: UPPER, LOWER and proper case  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    UPPER(City)                                              AS CityUpper,
    LOWER(Country)                                           AS CountryLower,
    CONCAT(LOWER(FirstName), '@shopdb.in')                   AS Email,
    CONCAT(UPPER(LEFT('kURUKSHETRA', 1)), LOWER(SUBSTRING('kURUKSHETRA', 2, 50))) AS ProperCase
FROM Customers;
```

## Practice

1. Show "FirstName LastName - Department" for every employee.
2. Create a username: lower-case first name + `_` + CustomerID.
3. Show ProductName in upper case and Category in lower case.
4. Why is `CONCAT_WS(' ', FirstName, LastName)` better than CONCAT for Sara?

---

[⬅ Day 047](../Day-047-Introduction-to-SQL-Functions/README.md) · [🏠 Home](../README.md) · [Day 049 ➡](../Day-049-String-Functions-TRIM-and-REPLACE/README.md)
