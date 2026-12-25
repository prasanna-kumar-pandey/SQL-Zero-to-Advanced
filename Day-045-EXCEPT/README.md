# Day 045 · EXCEPT

_Combining Data_

## Rows in the first query but not in the second
`EXCEPT` returns **distinct** rows of the first SELECT that **do not appear** in the second.
```sql
SELECT FirstName, LastName FROM Customers
EXCEPT
SELECT FirstName, LastName FROM Employees;      -- customers who are not also employees
```
- The **order of the queries matters** (A EXCEPT B ≠ B EXCEPT A).
- It compares **whole rows**, and treats NULLs as equal (unlike joins).
- Oracle calls it `MINUS`. MySQL supports EXCEPT from 8.0.31.

Uses: data quality ("rows in staging not loaded into the target"), finding new or deleted records between two snapshots, testing that a query change gives the same result (`A EXCEPT B` and `B EXCEPT A` both empty).

## Examples

### Example 1: Customers who never placed an order  ([`example_1.sql`](example_1.sql))

```sql
SELECT CustomerID FROM Customers
EXCEPT
SELECT CustomerID FROM Orders;
```

### Example 2: New orders not in the archive, and the other way  ([`example_2.sql`](example_2.sql))

```sql
SELECT OrderID FROM Orders
EXCEPT
SELECT OrderID FROM OrdersArchive;     -- everything except 1001

SELECT OrderID FROM OrdersArchive
EXCEPT
SELECT OrderID FROM Orders;            -- 901..905
```

### Example 3: Testing that two queries give the same result  ([`example_3.sql`](example_3.sql))

```sql
-- If both EXCEPTs return no rows, the two queries are equivalent
SELECT CustomerID FROM Customers WHERE Score > 500
EXCEPT
SELECT CustomerID FROM Customers WHERE NOT (Score <= 500);

SELECT CustomerID FROM Customers WHERE NOT (Score <= 500)
EXCEPT
SELECT CustomerID FROM Customers WHERE Score > 500;
```

## Practice

1. Products that were never ordered, using EXCEPT.
2. Cities where we have customers but never shipped anything.
3. What is the difference between EXCEPT and a left anti join?
4. Check whether `Price > 5000` and `Price >= 5001` return the same products.

---

[⬅ Day 044](../Day-044-UNION-ALL/README.md) · [🏠 Home](../README.md) · [Day 046 ➡](../Day-046-INTERSECT-and-Set-Operator-Use-Cases/README.md)
