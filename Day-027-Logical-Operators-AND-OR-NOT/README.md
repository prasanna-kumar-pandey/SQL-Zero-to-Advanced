# Day 027 · Logical Operators: AND, OR, NOT

_Filtering Data_

## Combining conditions
| Operator | True when |
|----------|-----------|
| `A AND B` | **both** are true |
| `A OR B` | **at least one** is true |
| `NOT A` | A is false |

## Precedence: NOT, then AND, then OR
```sql
WHERE Country = 'India' OR Country = 'USA' AND Score > 800
-- is read as:  Country = 'India' OR (Country = 'USA' AND Score > 800)
```
**Use parentheses** to say what you mean:
```sql
WHERE (Country = 'India' OR Country = 'USA') AND Score > 800
```

## Three-valued logic
With NULLs a condition can be TRUE, FALSE or **UNKNOWN**. WHERE keeps only TRUE.
| | TRUE | FALSE | UNKNOWN |
|--|------|-------|---------|
| **AND TRUE** | TRUE | FALSE | UNKNOWN |
| **OR FALSE** | TRUE | FALSE | UNKNOWN |
`NOT UNKNOWN` is still UNKNOWN, so `NOT (Score > 500)` does **not** return the NULL scores either.

## Examples

### Example 1: AND and OR  ([`example_1.sql`](example_1.sql))

```sql
-- Indian customers with a score above 600
SELECT FirstName, Country, Score
FROM Customers
WHERE Country = 'India' AND Score > 600;

-- Customers from the USA or the UK
SELECT FirstName, Country
FROM Customers
WHERE Country = 'USA' OR Country = 'UK';
```

### Example 2: Parentheses change the answer  ([`example_2.sql`](example_2.sql))

```sql
-- Without parentheses: every Indian, plus Americans above 800
SELECT FirstName, Country, Score FROM Customers
WHERE Country = 'India' OR Country = 'USA' AND Score > 800;

-- With parentheses: Indians or Americans, and above 800
SELECT FirstName, Country, Score FROM Customers
WHERE (Country = 'India' OR Country = 'USA') AND Score > 800;
```

### Example 3: NOT and the NULL trap  ([`example_3.sql`](example_3.sql))

```sql
SELECT FirstName, Score FROM Customers WHERE NOT Score > 500;     -- Rahul and Lukas (NULL) are missing
SELECT FirstName, Score FROM Customers WHERE NOT Score > 500 OR Score IS NULL;   -- now included
SELECT ProductName, Category FROM Products WHERE NOT Category = 'Electronics';
```

## Practice

1. Delivered orders with Sales above 20,000.
2. Employees in IT or HR earning less than 70,000.
3. Customers not from India and with a score of at least 500.
4. Predict the result of `WHERE NOT (Country = 'India' AND Score > 700)` before running it.

---

[⬅ Day 026](../Day-026-Comparison-Operators/README.md) · [🏠 Home](../README.md) · [Day 028 ➡](../Day-028-BETWEEN-Ranges/README.md)
