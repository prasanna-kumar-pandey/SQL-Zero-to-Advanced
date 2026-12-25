# Day 012 · DISTINCT: Removing Duplicate Rows

_Query Data (SELECT)_

## Syntax
```sql
SELECT DISTINCT column1, column2
FROM table;
```
- Returns each **unique combination** of the selected columns once.
- `DISTINCT` applies to the **whole row** of selected columns, not just the first column.
- NULLs are treated as equal: several NULLs appear as one NULL row.
- `COUNT(DISTINCT col)` counts unique non-NULL values.

## When to use it
- To see the list of possible values in a column (all countries, all statuses).
- Not as a fix for duplicates created by a wrong join: find and fix the join instead.
- DISTINCT needs sorting/hashing, so it costs time on big tables. Use it only when needed.

## Examples

### Example 1: Unique values of one column  ([`example_1.sql`](example_1.sql))

```sql
SELECT DISTINCT Country
FROM Customers;

SELECT DISTINCT OrderStatus
FROM Orders
ORDER BY OrderStatus;
```

### Example 2: DISTINCT on several columns  ([`example_2.sql`](example_2.sql))

```sql
-- Unique (Country, City) pairs
SELECT DISTINCT Country, City
FROM Customers
ORDER BY Country, City;

-- Which customer bought which product (each pair once)
SELECT DISTINCT CustomerID, ProductID
FROM Orders
ORDER BY CustomerID;
```

### Example 3: COUNT vs COUNT(DISTINCT)  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    COUNT(*)                   AS AllOrders,
    COUNT(DISTINCT CustomerID) AS DifferentCustomers,
    COUNT(DISTINCT ProductID)  AS DifferentProducts
FROM Orders;
```

## Practice

1. List all the different departments.
2. List each different (Category) of Products.
3. How many different cities did we ship to?
4. Is `SELECT DISTINCT Country, City` the same as `SELECT DISTINCT Country`? Explain.

---

[⬅ Day 011](../Day-011-HAVING-Filtering-Groups/README.md) · [🏠 Home](../README.md) · [Day 013 ➡](../Day-013-TOP-TOP-WITH-TIES-and-Paging-with-OFFSET-FETCH/README.md)
