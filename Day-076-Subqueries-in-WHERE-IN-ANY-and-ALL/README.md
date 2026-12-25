# Day 076 · Subqueries in WHERE: IN, ANY and ALL

_Advanced SQL Techniques_

## Comparison with a scalar subquery
`WHERE x > (SELECT AVG(x) FROM ...)` – the subquery must return one value.

## IN / NOT IN with a list
`WHERE CustomerID IN (SELECT CustomerID FROM Orders WHERE Sales > 50000)`. Remember the NOT IN + NULL trap (Day 29).

## ANY and ALL
Compare with **every value** of a list:
| Expression | True when |
|------------|-----------|
| `x > ANY (subquery)` | x is greater than **at least one** value (= greater than the minimum) |
| `x > ALL (subquery)` | x is greater than **every** value (= greater than the maximum) |
| `x = ANY (subquery)` | same as `IN` |
| `x <> ALL (subquery)` | same as `NOT IN` |

`ANY` and `SOME` mean the same. They are rare in practice (MIN/MAX subqueries are clearer), but you will meet them in exams and interviews.

## Examples

### Example 1: IN with a subquery  ([`example_1.sql`](example_1.sql))

```sql
-- Customers who bought an Electronics product
SELECT FirstName
FROM Customers
WHERE CustomerID IN (
    SELECT o.CustomerID
    FROM Orders AS o
    JOIN Products AS p ON o.ProductID = p.ProductID
    WHERE p.Category = 'Electronics'
);
```

### Example 2: ANY and ALL  ([`example_2.sql`](example_2.sql))

```sql
-- Female employees who earn more than at least one male employee
SELECT FirstName, Salary FROM Employees
WHERE Gender = 'F'
  AND Salary > ANY (SELECT Salary FROM Employees WHERE Gender = 'M');

-- Products more expensive than every Furniture item
SELECT ProductName, Price FROM Products
WHERE Price > ALL (SELECT Price FROM Products WHERE Category = 'Furniture');
```

### Example 3: The same results with MIN and MAX  ([`example_3.sql`](example_3.sql))

```sql
SELECT FirstName, Salary FROM Employees
WHERE Gender = 'F'
  AND Salary > (SELECT MIN(Salary) FROM Employees WHERE Gender = 'M');

SELECT ProductName, Price FROM Products
WHERE Price > (SELECT MAX(Price) FROM Products WHERE Category = 'Furniture');
```

## Practice

1. Products that were ordered by customers from Germany.
2. Employees who earn less than every IT employee.
3. Orders larger than all orders of customer 2.
4. Rewrite `x = ANY (...)` and `x <> ALL (...)` with IN / NOT IN.

---

[⬅ Day 075](../Day-075-Subqueries-in-FROM-and-SELECT/README.md) · [🏠 Home](../README.md) · [Day 077 ➡](../Day-077-Correlated-Subqueries-and-EXISTS/README.md)
