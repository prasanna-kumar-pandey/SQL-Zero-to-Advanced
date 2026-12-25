# Day 036 · RIGHT JOIN

_Combining Data_

## All rows of the right table
`RIGHT JOIN` is the mirror of LEFT JOIN: it keeps **every row of the right table** and fills the left-side columns with NULL when there is no match.
```sql
SELECT c.FirstName, o.OrderID
FROM Orders AS o
RIGHT JOIN Customers AS c ON c.CustomerID = o.CustomerID;   -- all customers
```
This gives the same rows as `Customers LEFT JOIN Orders`.

## Should you use RIGHT JOIN?
Most people **swap the tables and use LEFT JOIN** instead, so a query always reads "main table first, then extra details". Both are correct; consistency makes queries easier to read. Know RIGHT JOIN so you can read other people's code.

(SQLite added RIGHT JOIN only in version 3.39.)

## Examples

### Example 1: RIGHT JOIN keeps all products  ([`example_1.sql`](example_1.sql))

```sql
SELECT p.ProductID, p.ProductName, o.OrderID
FROM Orders AS o
RIGHT JOIN Products AS p
    ON o.ProductID = p.ProductID
ORDER BY p.ProductID;     -- Study Table (106) has no order: OrderID is NULL
```

### Example 2: The same result with LEFT JOIN (tables swapped)  ([`example_2.sql`](example_2.sql))

```sql
SELECT p.ProductID, p.ProductName, o.OrderID
FROM Products AS p
LEFT JOIN Orders AS o
    ON o.ProductID = p.ProductID
ORDER BY p.ProductID;
```

### Example 3: RIGHT JOIN with employees  ([`example_3.sql`](example_3.sql))

```sql
-- Every employee, with the orders they handled
SELECT e.FirstName, e.Department, o.OrderID
FROM Orders AS o
RIGHT JOIN Employees AS e ON o.SalesPersonID = e.EmployeeID
ORDER BY e.EmployeeID;
```

## Practice

1. Rewrite example 3 as a LEFT JOIN.
2. Use RIGHT JOIN to list all customers with their orders.
3. Which do you find easier to read, and why?
4. How many rows does example 1 return? Explain the number.

---

[⬅ Day 035](../Day-035-LEFT-JOIN/README.md) · [🏠 Home](../README.md) · [Day 037 ➡](../Day-037-FULL-JOIN/README.md)
