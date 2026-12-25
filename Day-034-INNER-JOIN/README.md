# Day 034 · INNER JOIN

_Combining Data_

## Only the matches
`INNER JOIN` (or just `JOIN`) returns rows that have a **match in both tables**. Rows without a partner disappear from both sides.
```sql
SELECT c.FirstName, o.OrderID, o.Sales
FROM Customers AS c
INNER JOIN Orders AS o ON c.CustomerID = o.CustomerID;
```
- Lukas (no orders) is not in the result.
- A customer with 3 orders appears 3 times: a join **multiplies** rows when the relationship is one-to-many.
- The order of the two tables does not change an inner join's result.
- `ON` can have several conditions: `ON a.X = b.X AND a.Y = b.Y`.
- If both tables have a column with the same name, prefix it with the table alias (`c.CustomerID`), otherwise *"Ambiguous column name"*.

Old style (avoid): `FROM Customers c, Orders o WHERE c.CustomerID = o.CustomerID`.

## Examples

### Example 1: Customers with their orders  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    c.CustomerID,
    c.FirstName,
    o.OrderID,
    o.OrderDate,
    o.Sales
FROM Customers AS c
INNER JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID, o.OrderDate;
```

### Example 2: Join then aggregate  ([`example_2.sql`](example_2.sql))

```sql
-- Total sales per category
SELECT p.Category, COUNT(*) AS Orders, SUM(o.Sales) AS TotalSales
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
GROUP BY p.Category
ORDER BY TotalSales DESC;
```

### Example 3: Join with extra conditions  ([`example_3.sql`](example_3.sql))

```sql
-- Delivered orders with the sales person's name
SELECT o.OrderID, e.FirstName AS SalesPerson, o.Sales
FROM Orders AS o
JOIN Employees AS e
    ON o.SalesPersonID = e.EmployeeID
WHERE o.OrderStatus = 'Delivered'
ORDER BY e.FirstName;
```

## Practice

1. Show OrderID, ProductName and Quantity for every order.
2. Total sales per customer first name.
3. Number of orders handled by each sales person (with their name).
4. Why does Lukas not appear in example 1?

---

[⬅ Day 033](../Day-033-Combining-Data-Joins-vs-Set-Operators/README.md) · [🏠 Home](../README.md) · [Day 035 ➡](../Day-035-LEFT-JOIN/README.md)
