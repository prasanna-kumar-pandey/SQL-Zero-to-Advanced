# Day 043 · Set Operators Rules and UNION

_Combining Data_

## Rules for all set operators
1. Each SELECT must have the **same number of columns**.
2. Corresponding columns must have **compatible data types**.
3. Columns are matched by **position**, not by name: be careful with order.
4. The **column names come from the first SELECT**.
5. `ORDER BY` is allowed **once, at the end**.
6. Each part can have its own WHERE, JOINs, GROUP BY.

## UNION
Returns all rows from both queries and **removes duplicates**.
```sql
SELECT FirstName, LastName FROM Customers
UNION
SELECT FirstName, LastName FROM Employees;
```
Removing duplicates means sorting/hashing: slower than UNION ALL.

## Examples

### Example 1: All people in the database (no duplicates)  ([`example_1.sql`](example_1.sql))

```sql
SELECT FirstName, LastName FROM Customers
UNION
SELECT FirstName, LastName FROM Employees
ORDER BY FirstName;
```

### Example 2: Adding a source column  ([`example_2.sql`](example_2.sql))

```sql
SELECT 'Customer' AS PersonType, FirstName, Country AS Info FROM Customers
UNION
SELECT 'Employee', FirstName, Department FROM Employees
ORDER BY PersonType, FirstName;
```

### Example 3: UNION removes the duplicate order  ([`example_3.sql`](example_3.sql))

```sql
-- Order 1001 is in both tables; UNION shows it once
SELECT OrderID, OrderDate, Sales FROM Orders
UNION
SELECT OrderID, OrderDate, Sales FROM OrdersArchive
ORDER BY OrderID;
```

## Practice

1. A single list of all cities from Customers and Orders.ShipCity without duplicates.
2. Why does `SELECT FirstName, Score FROM Customers UNION SELECT Salary, FirstName FROM Employees` fail or give nonsense?
3. Where must ORDER BY go in a UNION?
4. List every product name and every category name in one column.

---

[⬅ Day 042](../Day-042-How-to-Choose-the-Right-Join-and-Join-Multiple-Tables/README.md) · [🏠 Home](../README.md) · [Day 044 ➡](../Day-044-UNION-ALL/README.md)
