# Day 009 · ORDER BY: Sorting the Result

_Query Data (SELECT)_

## Syntax
```sql
SELECT ...
FROM ...
WHERE ...
ORDER BY column1 [ASC | DESC], column2 [ASC | DESC];
```
- `ASC` = ascending (A→Z, small→big, old→new), the **default**.
- `DESC` = descending.
- **Nested sorting**: with several columns, the second is used only when the first has ties. `ORDER BY Country ASC, Score DESC` sorts by country, and inside each country by score high to low.
- You can sort by a column **alias** or an **expression**: `ORDER BY Price * Quantity DESC`.
- You can sort by a column you do not display.
- Sorting by position (`ORDER BY 2`) works but is fragile; avoid it.

## NULLs in sorting
SQL Server puts **NULL first** in ascending order and last in descending order. (PostgreSQL does the opposite and supports `NULLS FIRST / NULLS LAST`.) To push NULLs to the end in SQL Server, sort by a `CASE` first (Day 59).

Without `ORDER BY`, the order of rows is **not guaranteed**. If order matters, always write it.

## Examples

### Example 1: Ascending and descending  ([`example_1.sql`](example_1.sql))

```sql
-- Highest score first
SELECT FirstName, Score
FROM Customers
ORDER BY Score DESC;

-- Cheapest product first (ASC is the default)
SELECT ProductName, Price
FROM Products
ORDER BY Price;
```

### Example 2: Sorting by several columns  ([`example_2.sql`](example_2.sql))

```sql
-- By country A-Z, and inside each country by score, best first
SELECT Country, FirstName, Score
FROM Customers
ORDER BY Country ASC, Score DESC;
```

### Example 3: Sorting by an alias and by a hidden column  ([`example_3.sql`](example_3.sql))

```sql
SELECT ProductName, Price * 1.18 AS PriceWithGST
FROM Products
ORDER BY PriceWithGST DESC;          -- the alias can be used in ORDER BY

SELECT FirstName, LastName
FROM Employees
ORDER BY Salary DESC;                -- Salary is not shown but still used for sorting
```

## Practice

1. List employees from the youngest to the oldest (BirthDate).
2. List orders by OrderDate, newest first.
3. List products by Category A-Z, then by Price high to low.
4. Where do the NULL scores appear in `ORDER BY Score ASC`? And with `DESC`?

---

[⬅ Day 008](../Day-008-WHERE-Filtering-Rows/README.md) · [🏠 Home](../README.md) · [Day 010 ➡](../Day-010-GROUP-BY-Summarising-Data/README.md)
