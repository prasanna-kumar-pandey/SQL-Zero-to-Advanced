# Day 039 · RIGHT ANTI JOIN and FULL ANTI JOIN

_Combining Data_

## Right anti join
Rows of the **right** table with no match in the left:
```sql
SELECT o.*
FROM Customers AS c
RIGHT JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;      -- orders whose customer does not exist ("orphans")
```
Like RIGHT JOIN itself, it is usually rewritten as a left anti join with the tables swapped.

## Full anti join
Rows **on either side without a match**: everything except the matches.
```sql
SELECT *
FROM A FULL JOIN B ON A.K = B.K
WHERE A.K IS NULL OR B.K IS NULL;
```
Perfect for **data quality checks**: rows that exist in one system but not the other.

```
 LEFT ANTI   : A only
 RIGHT ANTI  : B only
 FULL ANTI   : A only + B only (no overlap)
```

## Examples

### Example 1: Right anti join: orphan orders  ([`example_1.sql`](example_1.sql))

```sql
-- Add an order for a customer that does not exist, then find it
INSERT INTO Orders (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, OrderStatus, Quantity, Sales, CreatedAt)
VALUES (1099, 102, 99, 2, '2025-06-20', 'Pending', 1, 25000, '2025-06-20 10:00:00');

SELECT o.OrderID, o.CustomerID
FROM Customers AS c
RIGHT JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;
```

### Example 2: The same with LEFT JOIN (tables swapped)  ([`example_2.sql`](example_2.sql))

```sql
INSERT INTO Orders (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, OrderStatus, Quantity, Sales, CreatedAt)
VALUES (1099, 102, 99, 2, '2025-06-20', 'Pending', 1, 25000, '2025-06-20 10:00:00');

SELECT o.OrderID, o.CustomerID
FROM Orders AS o
LEFT JOIN Customers AS c ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;
```

### Example 3: Full anti join between Orders and the archive  ([`example_3.sql`](example_3.sql))

```sql
-- Orders that are only in one of the two tables
SELECT o.OrderID AS InOrders, a.OrderID AS InArchive
FROM Orders AS o
FULL JOIN OrdersArchive AS a ON o.OrderID = a.OrderID
WHERE o.OrderID IS NULL OR a.OrderID IS NULL
ORDER BY COALESCE(o.OrderID, a.OrderID);
```

## Practice

1. Find products in Orders that are missing from Products (none should exist; why?).
2. Full anti join of Customers and Orders on CustomerID: what do you get?
3. How could a foreign key prevent orphan orders?
4. Write example 3 using two left anti joins and UNION.

---

[⬅ Day 038](../Day-038-LEFT-ANTI-JOIN-Rows-Without-a-Match/README.md) · [🏠 Home](../README.md) · [Day 040 ➡](../Day-040-CROSS-JOIN-Every-Combination/README.md)
