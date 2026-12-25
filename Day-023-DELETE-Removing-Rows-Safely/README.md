# Day 023 · DELETE: Removing Rows Safely

_Data Manipulation (DML)_

## Syntax
```sql
DELETE FROM TableName
WHERE condition;
```
- ⚠️ **Without WHERE all rows are deleted.**
- Safe routine:
  1. Write `SELECT * FROM T WHERE condition;` and check the rows.
  2. Change `SELECT *` to `DELETE`.
  3. In important systems wrap it in a transaction (`BEGIN TRAN` … check … `COMMIT` or `ROLLBACK`).
- Rows referenced by a foreign key cannot be deleted (unless the FK has `ON DELETE CASCADE`).
- Delete using another table: `DELETE FROM Orders WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'UK');` or a join form `DELETE o FROM Orders o JOIN ...` (SQL Server).
- **Soft delete**: instead of deleting, mark a row as inactive (`IsDeleted = 1`). Common in real apps because history is kept.

## Examples

### Example 1: Delete chosen rows after checking them  ([`example_1.sql`](example_1.sql))

```sql
-- 1. Check
SELECT * FROM Orders WHERE OrderStatus = 'Cancelled';
-- 2. Delete
DELETE FROM Orders WHERE OrderStatus = 'Cancelled';
-- 3. Confirm
SELECT COUNT(*) AS OrdersLeft FROM Orders;
```

### Example 2: Delete with a subquery  ([`example_2.sql`](example_2.sql))

```sql
-- Remove the orders of customers from the UK
DELETE FROM Orders
WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'UK');

SELECT DISTINCT CustomerID FROM Orders ORDER BY CustomerID;
```

### Example 3: Soft delete instead of DELETE  ([`example_3.sql`](example_3.sql))

```sql
SELECT * INTO Demo_Products FROM Products;
ALTER TABLE Demo_Products ADD IsActive INT;
UPDATE Demo_Products SET IsActive = 1;

-- "Delete" product 107 but keep its history
UPDATE Demo_Products SET IsActive = 0 WHERE ProductID = 107;

SELECT ProductID, ProductName, IsActive FROM Demo_Products;
SELECT ProductName FROM Demo_Products WHERE IsActive = 1;    -- what the app shows
DROP TABLE Demo_Products;
```

## Practice

1. Delete all orders with Quantity greater than 4 (check them first).
2. Delete customers who have no orders. (Hint: `NOT IN (SELECT CustomerID FROM Orders)`.)
3. What is the difference between deleting all rows and TRUNCATE?
4. Design a soft-delete for Employees with the date they left.

---

[⬅ Day 022](../Day-022-UPDATE-Changing-Existing-Rows/README.md) · [🏠 Home](../README.md) · [Day 024 ➡](../Day-024-Transactions-BEGIN-COMMIT-ROLLBACK-and-ACID/README.md)
