# Day 013 · TOP, TOP WITH TIES and Paging with OFFSET-FETCH

_Query Data (SELECT)_

## TOP (SQL Server)
`TOP n` returns only the first n rows of the result. Combine it with `ORDER BY`, otherwise "first" is random.
```sql
SELECT TOP 3 FirstName, Score
FROM Customers
ORDER BY Score DESC;          -- the 3 best customers
```
- `TOP n PERCENT`: a percentage of the rows.
- `TOP n WITH TIES`: also returns rows that tie with the last one (needs ORDER BY).

## OFFSET … FETCH (paging)
```sql
ORDER BY OrderID
OFFSET 5 ROWS             -- skip 5 rows
FETCH NEXT 5 ROWS ONLY;   -- then take 5
```
Page k of size s: `OFFSET (k - 1) * s ROWS FETCH NEXT s ROWS ONLY`.

## Other databases
| SQL Server | MySQL / PostgreSQL / SQLite |
|------------|-----------------------------|
| `SELECT TOP 3 ... ORDER BY x` | `SELECT ... ORDER BY x LIMIT 3` |
| `OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY` | `LIMIT 5 OFFSET 5` (PostgreSQL also supports FETCH) |
| Oracle | `FETCH FIRST 3 ROWS ONLY` |

## Examples

### Example 1: Top N with ORDER BY  ([`example_1.sql`](example_1.sql))

```sql
-- The 3 most expensive products
SELECT TOP 3 ProductName, Price
FROM Products
ORDER BY Price DESC;

-- The 2 most recent orders
SELECT TOP 2 OrderID, OrderDate
FROM Orders
ORDER BY OrderDate DESC;
```

### Example 2: TOP WITH TIES  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only] (PostgreSQL 13+: FETCH FIRST 1 ROWS WITH TIES)
-- Orders with the highest Sales; 55,000 appears three times
SELECT TOP 1 WITH TIES OrderID, Sales
FROM Orders
ORDER BY Sales DESC;
```

### Example 3: Paging through orders, 5 per page  ([`example_3.sql`](example_3.sql))

```sql
-- Page 1
SELECT OrderID, OrderDate, Sales
FROM Orders
ORDER BY OrderID
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;

-- Page 2
SELECT OrderID, OrderDate, Sales
FROM Orders
ORDER BY OrderID
OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY;
```

## Practice

1. Show the 2 lowest-paid employees.
2. Show the 3 customers who joined most recently.
3. Show page 3 of Orders (5 rows per page) sorted by OrderDate.
4. Write question 1 in MySQL syntax.

---

[⬅ Day 012](../Day-012-DISTINCT-Removing-Duplicate-Rows/README.md) · [🏠 Home](../README.md) · [Day 014 ➡](../Day-014-Query-Order-and-Execution-Order-Putting-It-All-Together/README.md)
