# Day 030 · LIKE and Wildcards: Searching Text Patterns

_Filtering Data_

## Syntax
```sql
WHERE column LIKE 'pattern'
WHERE column NOT LIKE 'pattern'
```
| Wildcard | Matches | Example | Finds |
|----------|---------|---------|-------|
| `%` | any number of characters (also zero) | `'A%'` | starts with A |
| `_` | exactly one character | `'_a%'` | second letter a |
| `[abc]` | one of the characters (SQL Server) | `'[AEIOU]%'` | starts with a vowel |
| `[a-f]` | one character in a range (SQL Server) | `'[A-K]%'` | A to K |
| `[^abc]` | one character NOT in the list (SQL Server) | `'[^AEIOU]%'` | starts with a consonant |

Common patterns:
| Pattern | Meaning |
|---------|---------|
| `'Ka%'` | starts with Ka |
| `'%a'` | ends with a |
| `'%an%'` | contains "an" anywhere |
| `'____'` | exactly 4 characters |

- Case sensitivity follows the column's collation (usually not case-sensitive in SQL Server; PostgreSQL has `ILIKE` for case-insensitive).
- To search for a real `%` or `_`, escape it: `LIKE '%10!%%' ESCAPE '!'`, or in SQL Server `LIKE '%10[%]%'`.
- A pattern starting with `%` cannot use an index: slow on big tables.
- PostgreSQL and MySQL do not support `[...]` in LIKE; use regular expressions there (`~` in PostgreSQL, `REGEXP` in MySQL).

## Examples

### Example 1: Starts with, ends with, contains  ([`example_1.sql`](example_1.sql))

```sql
SELECT FirstName FROM Customers WHERE FirstName LIKE 'K%';       -- Kavya
SELECT FirstName FROM Customers WHERE FirstName LIKE '%a';       -- names ending in a
SELECT ProductName FROM Products WHERE ProductName LIKE '%Smart%';
```

### Example 2: Single-character wildcard and exact length  ([`example_2.sql`](example_2.sql))

```sql
SELECT FirstName FROM Customers WHERE FirstName LIKE '_a%';      -- second letter a
SELECT FirstName FROM Customers WHERE FirstName LIKE '____';     -- exactly 4 letters
SELECT City FROM Customers WHERE City NOT LIKE '%i%';
```

### Example 3: Character sets and ranges  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only] bracket wildcards
SELECT FirstName FROM Customers WHERE FirstName LIKE '[AEIOU]%';     -- starts with a vowel
SELECT FirstName FROM Customers WHERE FirstName LIKE '[^AEIOU]%';    -- starts with a consonant
SELECT FirstName FROM Customers WHERE FirstName LIKE '[A-K]%';
```

## Practice

1. Products whose name contains "o" twice (`'%o%o%'`).
2. Customers whose last name ends with "a".
3. Cities with exactly 5 letters.
4. Employees whose first name starts with A, K or M (two ways: OR + LIKE, and `[AKM]%`).

---

[⬅ Day 029](../Day-029-IN-and-NOT-IN-Matching-a-List/README.md) · [🏠 Home](../README.md) · [Day 031 ➡](../Day-031-Filtering-NULLs-IS-NULL-and-IS-NOT-NULL/README.md)
