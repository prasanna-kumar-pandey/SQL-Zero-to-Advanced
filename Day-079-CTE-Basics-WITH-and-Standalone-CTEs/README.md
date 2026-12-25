# Day 079 · CTE Basics: WITH and Standalone CTEs

_Advanced SQL Techniques_

## Common Table Expression
A **CTE** is a named temporary result defined with `WITH` and used by the query right after it:
```sql
WITH CustomerTotals AS (
    SELECT CustomerID, SUM(Sales) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
)
SELECT c.FirstName, t.TotalSpent
FROM Customers AS c
JOIN CustomerTotals AS t ON c.CustomerID = t.CustomerID;
```
- Exists only for **that one statement**.
- Makes queries **readable**: each step gets a name, read top to bottom instead of inside out.
- Can be **referenced several times** in the main query.
- `ORDER BY` is not allowed inside a CTE (unless with TOP).
- In SQL Server the statement before `WITH` must end with `;` (that's why people write `;WITH`).

## CTE vs subquery in FROM
Same power, but the CTE is written **first** and has a **name**: easier to read, test and reuse.

## Examples

### Example 1: A first CTE  ([`example_1.sql`](example_1.sql))

```sql
WITH CustomerTotals AS (
    SELECT CustomerID, COUNT(*) AS Orders, SUM(Sales) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
)
SELECT c.FirstName, c.Country, t.Orders, t.TotalSpent
FROM Customers AS c
JOIN CustomerTotals AS t ON c.CustomerID = t.CustomerID
ORDER BY t.TotalSpent DESC;
```

### Example 2: Using a CTE twice  ([`example_2.sql`](example_2.sql))

```sql
WITH ProductSales AS (
    SELECT ProductID, SUM(Sales) AS Sales
    FROM Orders
    GROUP BY ProductID
)
SELECT p.ProductName, s.Sales,
       ROUND(100.0 * s.Sales / (SELECT SUM(Sales) FROM ProductSales), 1) AS PctOfTotal
FROM ProductSales AS s
JOIN Products AS p ON p.ProductID = s.ProductID
WHERE s.Sales > (SELECT AVG(Sales) FROM ProductSales)
ORDER BY s.Sales DESC;
```

### Example 3: Filtering on a window function with a CTE  ([`example_3.sql`](example_3.sql))

```sql
WITH Ranked AS (
    SELECT FirstName, Department, Salary,
           DENSE_RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS SalaryRank
    FROM Employees
)
SELECT FirstName, Department, Salary
FROM Ranked
WHERE SalaryRank = 1
ORDER BY Department;
```

## Practice

1. A CTE with total sales per sales person, then show only those above 50,000 with their names.
2. A CTE of delivered orders, then the average sales per city from it.
3. Rewrite the two-step aggregation of Day 75 with a CTE.
4. Why do some people write `;WITH`?

---

[⬅ Day 078](../Day-078-Subqueries-vs-Joins/README.md) · [🏠 Home](../README.md) · [Day 080 ➡](../Day-080-Multiple-and-Nested-CTEs-Non-Recursive/README.md)
