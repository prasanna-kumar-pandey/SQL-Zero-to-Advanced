# Day 022 · UPDATE: Changing Existing Rows

_Data Manipulation (DML)_

## Syntax
```sql
UPDATE TableName
SET Column1 = value1,
    Column2 = value2
WHERE condition;
```
- ⚠️ **Without WHERE every row is updated.** Always write the WHERE first, and test it with a `SELECT` using the same WHERE.
- The new value can be an expression using the old value: `SET Salary = Salary * 1.10`.
- `SET Col = NULL` empties a value.
- **UPDATE with a JOIN** (SQL Server):
```sql
UPDATE o
SET o.ShipCity = c.City
FROM Orders AS o
JOIN Customers AS c ON o.CustomerID = c.CustomerID
WHERE ...;
```
(PostgreSQL: `UPDATE Orders o SET ... FROM Customers c WHERE o.CustomerID = c.CustomerID`; MySQL: `UPDATE Orders o JOIN Customers c ON ... SET ...`.)
- `@@ROWCOUNT` (SQL Server) tells how many rows were changed.

## Examples

### Example 1: Update one row and several columns  ([`example_1.sql`](example_1.sql))

```sql
-- Check first
SELECT * FROM Customers WHERE CustomerID = 4;

UPDATE Customers
SET LastName = 'Khan',
    Score = 500
WHERE CustomerID = 4;

SELECT * FROM Customers WHERE CustomerID = 4;
```

### Example 2: Update many rows with an expression  ([`example_2.sql`](example_2.sql))

```sql
-- 10% raise for the Sales department
SELECT FirstName, Salary FROM Employees WHERE Department = 'Sales';

UPDATE Employees
SET Salary = Salary * 1.10
WHERE Department = 'Sales';

SELECT FirstName, Salary FROM Employees WHERE Department = 'Sales';
-- Replace NULL scores by 0
UPDATE Customers SET Score = 0 WHERE Score IS NULL;
SELECT FirstName, Score FROM Customers;
```

### Example 3: UPDATE with values from another table  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only] UPDATE ... FROM ... JOIN form
-- Recalculate Sales from the current product price
UPDATE o
SET o.Sales = o.Quantity * p.Price
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
WHERE o.OrderStatus = 'Pending';

SELECT OrderID, Quantity, Sales, OrderStatus FROM Orders WHERE OrderStatus = 'Pending';
```

## Practice

1. Change the status of order 1012 to 'Shipped' and give it a ShipDate.
2. Increase every Accessories product price by 5%.
3. Set the City of all German customers to upper case (`UPPER`).
4. What would `UPDATE Employees SET Salary = 0` do? How do you protect yourself?

---

[⬅ Day 021](../Day-021-INSERT-SELECT-and-SELECT-INTO-Copying-Data/README.md) · [🏠 Home](../README.md) · [Day 023 ➡](../Day-023-DELETE-Removing-Rows-Safely/README.md)
