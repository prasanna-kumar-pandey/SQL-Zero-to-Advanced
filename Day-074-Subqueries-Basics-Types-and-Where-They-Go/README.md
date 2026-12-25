# Day 074 · Subqueries Basics: Types and Where They Go

_Advanced SQL Techniques_

## What is a subquery?
A **subquery** is a query inside another query, written in parentheses. The inner query runs and its result is used by the outer (main) query.
```sql
SELECT FirstName, Score
FROM Customers
WHERE Score > (SELECT AVG(Score) FROM Customers);   -- inner query: the average
```

## By what they return
| Type | Returns | Can be used |
|------|---------|-------------|
| **Scalar** | one value (1 row × 1 column) | anywhere a value is allowed: SELECT, WHERE, comparisons |
| **Row/list** | one column, many rows | with `IN`, `ANY`, `ALL` |
| **Table** | many rows and columns | in FROM (a **derived table**, needs an alias), with `EXISTS` |

## By where they are
- in **SELECT**: a calculated column (must be scalar)
- in **FROM**: a temporary result to query further
- in **WHERE / HAVING**: to filter
- in **JOIN**: join to a derived table

## By dependency
- **Non-correlated**: runs once, independent of the outer query.
- **Correlated**: uses a column of the outer query, runs once per outer row (Day 77).

Subqueries are a great way to break a problem into steps: first compute something, then use it.

## Examples

### Example 1: A scalar subquery in WHERE (with MAX and MIN)  ([`example_1.sql`](example_1.sql))

```sql
-- The most expensive product(s)
SELECT ProductName, Price
FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products);

-- Employees earning the minimum salary of the company
SELECT FirstName, Salary
FROM Employees
WHERE Salary = (SELECT MIN(Salary) FROM Employees);
```

### Example 2: Above-average customers  ([`example_2.sql`](example_2.sql))

```sql
SELECT FirstName, Score,
       (SELECT AVG(Score) FROM Customers) AS AvgScore
FROM Customers
WHERE Score > (SELECT AVG(Score) FROM Customers)
ORDER BY Score DESC;
```

### Example 3: A subquery must return one value where one value is expected  ([`example_3.sql`](example_3.sql))

```sql
-- Works: one value
SELECT OrderID FROM Orders WHERE CustomerID = (SELECT CustomerID FROM Customers WHERE FirstName = 'Kavya');
-- Would fail if the subquery returned several rows ("Subquery returned more than 1 value"):
--   WHERE CustomerID = (SELECT CustomerID FROM Customers WHERE Country = 'India')
-- Use IN for a list:
SELECT OrderID, CustomerID FROM Orders
WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'India');
```

## Practice

1. Products cheaper than the average product price.
2. The employee(s) with the highest salary in the company.
3. Orders of the customer with the highest score.
4. Classify each subquery in today's examples by type and location.

---

[⬅ Day 073](../Day-073-Window-Value-Functions-FIRST-VALUE-and-LAST-VALUE/README.md) · [🏠 Home](../README.md) · [Day 075 ➡](../Day-075-Subqueries-in-FROM-and-SELECT/README.md)
