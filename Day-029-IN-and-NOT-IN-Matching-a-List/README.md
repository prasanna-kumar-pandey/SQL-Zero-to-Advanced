# Day 029 · IN and NOT IN: Matching a List

_Filtering Data_

## Syntax
```sql
WHERE column IN (value1, value2, value3)
WHERE column NOT IN (value1, value2)
WHERE column IN (SELECT ... )            -- a list from a subquery (Day 76)
```
- `IN` is a short way to write many `OR`s: `Country IN ('India', 'USA')` = `Country = 'India' OR Country = 'USA'`.
- Easier to read and to extend.

## The NOT IN + NULL trap
If the list contains a **NULL**, `NOT IN` returns **no rows at all**: `x NOT IN (1, NULL)` means `x <> 1 AND x <> NULL`, and `x <> NULL` is UNKNOWN. When the list comes from a subquery whose column can be NULL, use `NOT EXISTS` (Day 77) or filter the NULLs out.

## Examples

### Example 1: IN with text and numbers  ([`example_1.sql`](example_1.sql))

```sql
SELECT FirstName, Country FROM Customers WHERE Country IN ('USA', 'UK', 'Germany');
SELECT OrderID, ProductID FROM Orders WHERE ProductID IN (101, 108);
```

### Example 2: NOT IN  ([`example_2.sql`](example_2.sql))

```sql
SELECT OrderID, OrderStatus FROM Orders WHERE OrderStatus NOT IN ('Delivered', 'Cancelled');
SELECT FirstName, Department FROM Employees WHERE Department NOT IN ('Sales', 'IT');
```

### Example 3: IN with a subquery and the NULL trap  ([`example_3.sql`](example_3.sql))

```sql
-- Customers who placed at least one order
SELECT FirstName FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders);

-- NOT IN with a NULL in the list returns nothing!
SELECT FirstName FROM Employees WHERE EmployeeID NOT IN (2, 3, NULL);
-- Fix: keep NULLs out of the list
SELECT FirstName FROM Employees
WHERE EmployeeID NOT IN (SELECT ManagerID FROM Employees WHERE ManagerID IS NOT NULL);   -- non-managers
```

## Practice

1. Products in the Furniture or Accessories categories.
2. Orders handled by sales persons 2 or 4.
3. Customers who never ordered (NOT IN with a subquery).
4. Explain why `EmployeeID NOT IN (SELECT ManagerID FROM Employees)` returns no rows.

---

[⬅ Day 028](../Day-028-BETWEEN-Ranges/README.md) · [🏠 Home](../README.md) · [Day 030 ➡](../Day-030-LIKE-and-Wildcards-Searching-Text-Patterns/README.md)
