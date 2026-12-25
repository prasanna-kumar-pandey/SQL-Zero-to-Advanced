# Day 049 · String Functions: TRIM and REPLACE

_Row-Level Functions_

## TRIM, LTRIM, RTRIM
Remove leading/trailing spaces: `TRIM('  Delhi  ')` → `'Delhi'`.
- `LTRIM` removes from the left, `RTRIM` from the right.
- SQL Server 2022 also has `TRIM(LEADING 'x' FROM ...)` and `TRIM('.,' FROM text)` for other characters.
- Spaces typed by users break comparisons (`'Delhi ' = 'Delhi'` is true in SQL Server for trailing spaces, but `LEN` and joins in other databases differ). Clean data before using it.
- Find dirty values: `WHERE City <> TRIM(City)` or `LEN(City) <> LEN(TRIM(City))` (`LEN` ignores trailing spaces; use `DATALENGTH` to see them).

## REPLACE
`REPLACE(text, old, new)` replaces **every** occurrence: `REPLACE('98765-43210', '-', '')` → `'9876543210'`.
- Replace with `''` to remove characters.
- Nest REPLACE calls to clean several characters.
- `TRANSLATE(text, 'abc', 'xyz')` replaces character by character (2017+).

## Examples

### Example 1: Cleaning spaces  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    CONCAT('|', '  Kurukshetra  ', '|')          AS Original,
    CONCAT('|', TRIM('  Kurukshetra  '), '|')    AS Trimmed,
    CONCAT('|', LTRIM('  Kurukshetra  '), '|')   AS LeftTrimmed,
    CONCAT('|', RTRIM('  Kurukshetra  '), '|')   AS RightTrimmed;
```

### Example 2: Finding values with extra spaces  ([`example_2.sql`](example_2.sql))

```sql
DROP TABLE IF EXISTS Demo_Raw;
CREATE TABLE Demo_Raw (ID INT, City VARCHAR(50));
INSERT INTO Demo_Raw VALUES (1, 'Delhi'), (2, ' Pune'), (3, 'Mumbai  '), (4, ' Satna ');
SELECT ID, CONCAT('[', City, ']') AS Shown, CONCAT('[', TRIM(City), ']') AS Cleaned
FROM Demo_Raw
WHERE City <> TRIM(City) OR City LIKE ' %';
UPDATE Demo_Raw SET City = TRIM(City);
SELECT ID, CONCAT('[', City, ']') AS City FROM Demo_Raw;
DROP TABLE Demo_Raw;
```

### Example 3: REPLACE for cleaning and formatting  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    REPLACE('98765-43210', '-', '')                 AS PhoneDigits,
    REPLACE('report.txt', '.txt', '.csv')           AS NewFileName,
    REPLACE(REPLACE('(011) 2345-6789', '(', ''), ')', '') AS NoBrackets,
    REPLACE(ProductName, ' ', '_')                  AS Slug
FROM Products;
```

## Practice

1. Remove all spaces from `' S Q L '`.
2. Replace 'Electronics' by 'Electronic Items' in a list of categories.
3. Find customers whose FirstName has leading or trailing spaces (none in ShopDB; prove it).
4. Turn `'2025/06/01'` into `'2025-06-01'`.

---

[⬅ Day 048](../Day-048-String-Functions-CONCAT-UPPER-LOWER/README.md) · [🏠 Home](../README.md) · [Day 050 ➡](../Day-050-String-Functions-LEN-LEFT-RIGHT-SUBSTRING-and-CHARINDEX/README.md)
