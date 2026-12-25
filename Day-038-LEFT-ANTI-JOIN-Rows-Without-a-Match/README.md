# Day 038 · LEFT ANTI JOIN: Rows Without a Match

_Combining Data_

## Finding what is missing
A **left anti join** returns rows of the left table that have **no match** in the right table. SQL has no `ANTI JOIN` keyword; you build it:
```sql
SELECT c.*
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;          -- no partner found
```
Other ways to write the same thing:
```sql
WHERE NOT EXISTS (SELECT 1 FROM Orders o WHERE o.CustomerID = c.CustomerID)   -- often the fastest, NULL-safe
WHERE c.CustomerID NOT IN (SELECT CustomerID FROM Orders)                    -- careful with NULLs
```
Typical questions: customers who never ordered, products never sold, students who did not submit, meters that sent no reading today.

## Examples

### Example 1: Customers who never ordered  ([`example_1.sql`](example_1.sql))

```sql
SELECT c.CustomerID, c.FirstName
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;
```

### Example 2: Products never sold, three ways  ([`example_2.sql`](example_2.sql))

```sql
SELECT p.ProductName
FROM Products AS p
LEFT JOIN Orders AS o ON p.ProductID = o.ProductID
WHERE o.ProductID IS NULL;

SELECT p.ProductName FROM Products AS p
WHERE NOT EXISTS (SELECT 1 FROM Orders AS o WHERE o.ProductID = p.ProductID);

SELECT ProductName FROM Products
WHERE ProductID NOT IN (SELECT ProductID FROM Orders);
```

### Example 3: Employees who sold nothing  ([`example_3.sql`](example_3.sql))

```sql
SELECT e.EmployeeID, e.FirstName, e.Department
FROM Employees AS e
LEFT JOIN Orders AS o ON o.SalesPersonID = e.EmployeeID
WHERE o.OrderID IS NULL
ORDER BY e.EmployeeID;
```

## Practice

1. Customers with no delivered order (careful: put the status condition in ON).
2. Products not sold in 2025 Q2.
3. Write example 1 with NOT EXISTS.
4. Why is the anti-join test `o.CustomerID IS NULL` and not `o.Sales IS NULL`?

---

[⬅ Day 037](../Day-037-FULL-JOIN/README.md) · [🏠 Home](../README.md) · [Day 039 ➡](../Day-039-RIGHT-ANTI-JOIN-and-FULL-ANTI-JOIN/README.md)
