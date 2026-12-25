# Day 006 · SELECT and FROM: Choosing Columns and Aliases

_Query Data (SELECT)_

## The simplest query
```sql
SELECT column1, column2     -- what you want to see
FROM table_name;            -- where the data is
```
- `SELECT *` returns **all columns** in the table's order. Handy for exploring; in real work list only the columns you need (faster, clearer, and not broken when columns are added).
- The columns appear in the order you write them.
- A column can be listed twice or in any order.

## Aliases with `AS`
- A **column alias** renames a column in the result: `SELECT Score AS CustomerScore`.
- If the alias has spaces, use brackets or double quotes: `AS [Customer Score]` (SQL Server), `AS "Customer Score"` (standard).
- `AS` is optional (`Score CustomerScore`) but writing it is clearer.
- A **table alias** gives a short name to a table: `FROM Customers AS c`, then `c.FirstName`. Very useful in joins.

## Static values
You can select fixed values, which appear on every row: `SELECT 'New' AS CustomerType, FirstName FROM Customers`.

> **MySQL/PostgreSQL:** the same. MySQL uses back-ticks `` `Customer Score` `` for names with spaces; PostgreSQL uses `"Customer Score"`.

## Examples

### Example 1: All columns vs chosen columns  ([`example_1.sql`](example_1.sql))

```sql
-- Everything
SELECT *
FROM Customers;

-- Only the columns we need, in our own order
SELECT Country, FirstName, Score
FROM Customers;
```

### Example 2: Column aliases and table aliases  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    FirstName AS Name,
    Country   AS [Customer Country],     -- brackets because of the space
    Score     AS Points
FROM Customers;

SELECT
    c.CustomerID,
    c.FirstName
FROM Customers AS c;                     -- c is a short name for Customers
```

### Example 3: Static values next to real columns  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    'ShopDB'   AS Source,               -- same text on every row
    2025       AS ReportYear,
    ProductName,
    Price
FROM Products;
```

## Practice

1. Show the first name, last name and department of every employee.
2. Show ProductName as `Item` and Price as `Price in Rs`.
3. Show OrderID, OrderDate and Sales from Orders using the table alias `o`.
4. Add a column `'Active'` called `Status` to a list of all customers.

---

[⬅ Day 005](../Day-005-The-ShopDB-Data-Model-and-Writing-Good-SQL/README.md) · [🏠 Home](../README.md) · [Day 007 ➡](../Day-007-Expressions-and-Calculated-Columns-in-SELECT/README.md)
