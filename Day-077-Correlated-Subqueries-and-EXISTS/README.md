# Day 077 · Correlated Subqueries and EXISTS

_Advanced SQL Techniques_

## Correlated subquery
The inner query refers to a column of the **outer** query, so it is evaluated **for each outer row**:
```sql
SELECT FirstName, Department, Salary
FROM Employees AS e
WHERE Salary > (SELECT AVG(Salary)
                FROM Employees AS x
                WHERE x.Department = e.Department);   -- e comes from outside
```
"Employees earning more than the average **of their own department**."

## EXISTS / NOT EXISTS
`EXISTS (subquery)` is TRUE if the subquery returns **at least one row**. The selected columns don't matter, so people write `SELECT 1`.
```sql
WHERE EXISTS (SELECT 1 FROM Orders o WHERE o.CustomerID = c.CustomerID)       -- has orders
WHERE NOT EXISTS (SELECT 1 FROM Orders o WHERE o.CustomerID = c.CustomerID)   -- has none
```
- Stops at the first match: efficient.
- `NOT EXISTS` is **NULL-safe**, unlike `NOT IN`.
- The standard pattern for semi joins (exists) and anti joins (not exists).

## Examples

### Example 1: Above the department average  ([`example_1.sql`](example_1.sql))

```sql
SELECT e.FirstName, e.Department, e.Salary
FROM Employees AS e
WHERE e.Salary > (
    SELECT AVG(x.Salary)
    FROM Employees AS x
    WHERE x.Department = e.Department
);
```

### Example 2: EXISTS and NOT EXISTS  ([`example_2.sql`](example_2.sql))

```sql
-- Customers with at least one delivered order
SELECT c.FirstName
FROM Customers AS c
WHERE EXISTS (
    SELECT 1 FROM Orders AS o
    WHERE o.CustomerID = c.CustomerID AND o.OrderStatus = 'Delivered'
);

-- Employees who are not anybody's manager
SELECT e.FirstName
FROM Employees AS e
WHERE NOT EXISTS (SELECT 1 FROM Employees AS x WHERE x.ManagerID = e.EmployeeID);
```

### Example 3: A correlated subquery in SELECT: running count and last order  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    o.OrderID,
    o.CustomerID,
    o.OrderDate,
    (SELECT COUNT(*) FROM Orders AS x
     WHERE x.CustomerID = o.CustomerID AND x.OrderDate <= o.OrderDate) AS OrderNumberOfCustomer,
    (SELECT MAX(x.OrderDate) FROM Orders AS x
     WHERE x.CustomerID = o.CustomerID AND x.OrderDate < o.OrderDate)  AS PreviousOrderDate
FROM Orders AS o
ORDER BY o.CustomerID, o.OrderDate;
```

## Practice

1. Products priced above their category's average (correlated).
2. Customers who ordered in both January and April (two EXISTS).
3. Rewrite example 3 with window functions (ROW_NUMBER and LAG). Which is easier?
4. Why is NOT EXISTS safer than NOT IN?

---

[⬅ Day 076](../Day-076-Subqueries-in-WHERE-IN-ANY-and-ALL/README.md) · [🏠 Home](../README.md) · [Day 078 ➡](../Day-078-Subqueries-vs-Joins/README.md)
