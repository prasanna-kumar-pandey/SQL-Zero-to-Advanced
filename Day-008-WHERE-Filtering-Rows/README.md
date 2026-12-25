# Day 008 · WHERE: Filtering Rows

_Query Data (SELECT)_

## Syntax
```sql
SELECT columns
FROM table
WHERE condition;     -- keeps only the rows where the condition is TRUE
```
- The condition is checked **row by row**.
- Text and dates go in **single quotes**: `WHERE Country = 'India'`, `WHERE OrderDate >= '2025-03-01'`.
- Numbers have no quotes: `WHERE Score > 500`.
- Text comparison is **not case-sensitive** in a default SQL Server installation (`'india' = 'India'`), but it is case-sensitive in PostgreSQL.
- Rows where the condition is **NULL** (unknown) are also removed. `WHERE Score > 500` drops customers whose Score is NULL.

You will learn all operators in the Filtering phase (Days 26–32). Today: simple comparisons with `=`, `>`, `<`.

## Examples

### Example 1: Filter with a number and with text  ([`example_1.sql`](example_1.sql))

```sql
-- Customers with a score above 600
SELECT FirstName, Score
FROM Customers
WHERE Score > 600;

-- Customers from India
SELECT FirstName, City, Country
FROM Customers
WHERE Country = 'India';
```

### Example 2: Filter with a date  ([`example_2.sql`](example_2.sql))

```sql
-- Orders placed from 1 April 2025 onwards
SELECT OrderID, OrderDate, Sales
FROM Orders
WHERE OrderDate >= '2025-04-01';
```

### Example 3: WHERE with a calculated condition  ([`example_3.sql`](example_3.sql))

```sql
-- Orders where each unit cost more than 10,000
SELECT OrderID, Sales, Quantity, Sales / Quantity AS UnitPrice
FROM Orders
WHERE Sales / Quantity > 10000;
```

## Practice

1. List all employees in the Sales department.
2. List products cheaper than Rs 3,000.
3. List orders with status 'Pending'.
4. List customers who joined before 2024-01-01.

---

[⬅ Day 007](../Day-007-Expressions-and-Calculated-Columns-in-SELECT/README.md) · [🏠 Home](../README.md) · [Day 009 ➡](../Day-009-ORDER-BY-Sorting-the-Result/README.md)
