# Day 028 · BETWEEN: Ranges

_Filtering Data_

## Syntax
```sql
WHERE column BETWEEN low AND high      -- low <= column <= high (both ends INCLUDED)
WHERE column NOT BETWEEN low AND high
```
- Works on numbers, dates and text.
- `low` must be the smaller value: `BETWEEN 900 AND 100` returns nothing.
- Same as `column >= low AND column <= high`.

## The date trap
For a `DATETIME2` column, `BETWEEN '2025-03-01' AND '2025-03-31'` misses everything **after midnight** on 31 March (it means up to `2025-03-31 00:00:00`). Safer for date-times:
```sql
WHERE CreatedAt >= '2025-03-01' AND CreatedAt < '2025-04-01'
```
For a pure `DATE` column, BETWEEN is fine.

## Examples

### Example 1: Numeric ranges  ([`example_1.sql`](example_1.sql))

```sql
SELECT ProductName, Price FROM Products WHERE Price BETWEEN 2000 AND 10000;
SELECT FirstName, Salary FROM Employees WHERE Salary NOT BETWEEN 60000 AND 90000;
```

### Example 2: Date ranges on a DATE column  ([`example_2.sql`](example_2.sql))

```sql
-- Orders placed in the first quarter of 2025
SELECT OrderID, OrderDate FROM Orders
WHERE OrderDate BETWEEN '2025-01-01' AND '2025-03-31'
ORDER BY OrderDate;
```

### Example 3: The DATETIME trap and the safe pattern  ([`example_3.sql`](example_3.sql))

```sql
-- CreatedAt has a time part: this misses orders created during 22 March
SELECT OrderID, CreatedAt FROM Orders
WHERE CreatedAt BETWEEN '2025-03-01' AND '2025-03-22';

-- Safe: from the start of the first day to before the day after the last day
SELECT OrderID, CreatedAt FROM Orders
WHERE CreatedAt >= '2025-03-01' AND CreatedAt < '2025-03-23';
```

## Practice

1. Customers with a score between 500 and 800.
2. Employees born in the 1990s.
3. Orders shipped in February 2025.
4. Why does example 3's first query miss order 1009?

---

[⬅ Day 027](../Day-027-Logical-Operators-AND-OR-NOT/README.md) · [🏠 Home](../README.md) · [Day 029 ➡](../Day-029-IN-and-NOT-IN-Matching-a-List/README.md)
