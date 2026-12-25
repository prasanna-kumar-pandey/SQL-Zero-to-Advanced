# Day 050 · String Functions: LEN, LEFT, RIGHT, SUBSTRING and CHARINDEX

_Row-Level Functions_

## Length
- `LEN(text)`: number of characters (ignores **trailing** spaces).
- `DATALENGTH(text)`: number of bytes (counts everything; NVARCHAR uses 2 bytes per character).
- MySQL: `CHAR_LENGTH`; PostgreSQL: `LENGTH`.

## Extracting parts
| Function | Returns | Example → result |
|----------|---------|------------------|
| `LEFT(text, n)` | first n characters | `LEFT('Kurukshetra', 4)` → `Kuru` |
| `RIGHT(text, n)` | last n characters | `RIGHT('Kurukshetra', 6)` → `kshetra`'s last 6 = `shetra` |
| `SUBSTRING(text, start, length)` | `length` characters from position `start` (1-based) | `SUBSTRING('Kurukshetra', 5, 3)` → `ksh` |
| `CHARINDEX(find, text)` | position of `find` (0 if not found) | `CHARINDEX('@', 'a@b.com')` → 2 |
| `PATINDEX('%pattern%', text)` | position of a LIKE pattern | `PATINDEX('%[0-9]%', 'ab12')` → 3 |

Combine them to cut text at a separator:
```sql
LEFT(Email, CHARINDEX('@', Email) - 1)                    -- user name
SUBSTRING(Email, CHARINDEX('@', Email) + 1, LEN(Email))   -- domain
```
MySQL: `LOCATE`/`INSTR`; PostgreSQL: `POSITION('@' IN Email)` or `STRPOS`.

## Examples

### Example 1: Length and first/last letters  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    FirstName,
    LEN(FirstName)      AS Letters,
    LEFT(FirstName, 2)  AS First2,
    RIGHT(FirstName, 2) AS Last2,
    SUBSTRING(FirstName, 2, LEN(FirstName))  AS WithoutFirstLetter
FROM Customers;
```

### Example 2: Splitting an e-mail address  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    Email,
    CHARINDEX('@', Email)                                   AS AtPosition,
    LEFT(Email, CHARINDEX('@', Email) - 1)                  AS UserName,
    SUBSTRING(Email, CHARINDEX('@', Email) + 1, LEN(Email)) AS Domain
FROM (VALUES ('asha.rao@nitkkr.ac.in'), ('ravi@gmail.com'), ('kavya.iyer@shopdb.in')) AS t(Email);
```

### Example 3: Masking and codes  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    CONCAT(LEFT('9876543210', 2), 'XXXXXX', RIGHT('9876543210', 2)) AS MaskedPhone,
    CONCAT(UPPER(LEFT(p.Category, 3)), '-', p.ProductID)             AS ProductCode,
    SUBSTRING(CAST(o.OrderDate AS VARCHAR(10)), 1, 7)                AS YearMonthText
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID;      -- ProductID exists in both: use the alias
```

## Practice

1. Show the initials of every employee (first letter of first and last name).
2. Extract the year from the text `'INV-2025-0042'` with SUBSTRING.
3. Find customers whose first name is longer than their last name.
4. From `'Delhi, India'` extract the city and the country with CHARINDEX.

---

[⬅ Day 049](../Day-049-String-Functions-TRIM-and-REPLACE/README.md) · [🏠 Home](../README.md) · [Day 051 ➡](../Day-051-More-String-Functions-REVERSE-REPLICATE-STRING-AGG-STRING-SPLIT/README.md)
