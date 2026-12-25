# Day 101 · AI for Performance Optimization and a Safe AI Workflow

_AI & SQL_

## Asking for optimisation
Give the AI: the query, the table sizes, the **existing indexes**, and ideally the **execution plan** (or `STATISTICS IO` output). Ask: "Why is this slow? Suggest index changes and a rewrite, explain each change, and keep the result identical."

Typical good suggestions to look for: SARGable rewrites, covering indexes, replacing correlated subqueries with window functions or joins, pre-aggregation, removing `DISTINCT`/`SELECT *`, `UNION ALL` instead of `UNION`.

## A safe workflow with AI
```
1. Describe   -> give schema, dialect, sample data, expected output
2. Generate   -> get the query
3. Understand -> ask for an explanation until you can explain it yourself
4. Verify     -> run on small known data; check row counts and a few rows by hand;
                 compare with another method (EXCEPT both ways)
5. Measure    -> execution plan / STATISTICS IO before and after
6. Document   -> comments + short description
```
AI makes you **faster**, not right. The responsibility for correct results stays with you, especially for UPDATE/DELETE (always test inside a transaction).

## Examples

### Example 1: A slow pattern and the AI-suggested rewrite  ([`example_1.sql`](example_1.sql))

```sql
-- Slow pattern: function on the column and a correlated subquery per row
SELECT o.OrderID, o.Sales,
       (SELECT COUNT(*) FROM Orders AS x WHERE x.CustomerID = o.CustomerID) AS CustomerOrders
FROM Orders AS o
WHERE YEAR(o.OrderDate) = 2025;

-- Suggested rewrite: SARGable date range + one window function
SELECT OrderID, Sales,
       COUNT(*) OVER (PARTITION BY CustomerID) AS CustomerOrders
FROM Orders
WHERE OrderDate >= '2025-01-01' AND OrderDate < '2026-01-01';
-- (Careful: identical here only because all orders are from 2025. Verify such assumptions!)
```

### Example 2: Verifying an optimisation keeps the same result  ([`example_2.sql`](example_2.sql))

```sql
WITH Before_ AS (
    SELECT o.OrderID, (SELECT COUNT(*) FROM Orders AS x WHERE x.CustomerID = o.CustomerID) AS c
    FROM Orders AS o
),
After_ AS (
    SELECT OrderID, COUNT(*) OVER (PARTITION BY CustomerID) AS c
    FROM Orders
)
SELECT 'only before' AS Diff, * FROM (SELECT * FROM Before_ EXCEPT SELECT * FROM After_) AS a
UNION ALL
SELECT 'only after', * FROM (SELECT * FROM After_ EXCEPT SELECT * FROM Before_) AS b;
-- 0 rows = the rewrite is safe on this data
```

### Example 3: Testing an AI-generated UPDATE inside a transaction  ([`example_3.sql`](example_3.sql))

```sql
-- AI suggestion: "give a 5% raise to employees earning below their department average"
BEGIN TRANSACTION;
    UPDATE Employees
    SET Salary = Salary * 1.05
    WHERE Salary < (SELECT AVG(x.Salary) FROM Employees AS x WHERE x.Department = Employees.Department);
    SELECT FirstName, Department, Salary FROM Employees ORDER BY Department;   -- inspect
ROLLBACK;   -- undo while testing; use COMMIT only when the result is right
```

## Practice

1. Take a slow query of yours, give an AI its plan and indexes, and test its suggestion.
2. Verify the suggestion returns identical results with EXCEPT both ways.
3. Why is the comment in example 1 important?
4. Write your own 6-step checklist for working with AI on SQL.

---

[⬅ Day 100](../Day-100-AI-for-Translating-Between-Databases-and-Generating-Sample-Data/README.md) · [🏠 Home](../README.md) · [Day 102 ➡](../Day-102-Subtotals-and-Grand-Totals-ROLLUP-CUBE-and-GROUPING-SETS/README.md)
