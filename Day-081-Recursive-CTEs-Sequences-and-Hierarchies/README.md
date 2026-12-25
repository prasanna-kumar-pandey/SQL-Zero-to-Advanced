# Day 081 · Recursive CTEs: Sequences and Hierarchies

_Advanced SQL Techniques_

## Structure
A **recursive CTE** refers to **itself**. It has two parts joined by `UNION ALL`:
```sql
WITH Numbers AS (
    SELECT 1 AS n                    -- 1. anchor: the starting row(s)
    UNION ALL
    SELECT n + 1 FROM Numbers        -- 2. recursive part: uses the previous rows
    WHERE n < 10                     -- 3. stop condition!
)
SELECT n FROM Numbers;
```
It repeats the recursive part until it returns no new rows.

- Without a stop condition it loops until SQL Server's limit (100 levels by default) and fails. Change it with `OPTION (MAXRECURSION 1000)` (0 = no limit) at the end of the query.
- PostgreSQL and MySQL need `WITH RECURSIVE`.

## Uses
- **Number and date sequences** (calendars, filling gaps).
- **Hierarchies**: employee → manager → manager's manager (org charts), folders, bill of materials, category trees.
- **Graph paths**: routes between stations.

## Examples

### Example 1: A sequence of numbers and of dates  ([`example_1.sql`](example_1.sql))

```sql
WITH Numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM Numbers WHERE n < 10
)
SELECT n, n * n AS Square FROM Numbers;

WITH Days AS (
    SELECT CAST('2025-06-01' AS DATE) AS d
    UNION ALL
    SELECT DATEADD(day, 1, d) FROM Days WHERE d < '2025-06-07'
)
SELECT d, DATENAME(weekday, d) AS DayName FROM Days;
```

### Example 2: The employee hierarchy with levels  ([`example_2.sql`](example_2.sql))

```sql
WITH OrgChart AS (
    SELECT EmployeeID, FirstName, ManagerID, 1 AS Level,
           CAST(FirstName AS VARCHAR(200)) AS Path
    FROM Employees
    WHERE ManagerID IS NULL                         -- anchor: the top boss
    UNION ALL
    SELECT e.EmployeeID, e.FirstName, e.ManagerID, o.Level + 1,
           CAST(CONCAT(o.Path, ' > ', e.FirstName) AS VARCHAR(200))
    FROM Employees AS e
    JOIN OrgChart AS o ON e.ManagerID = o.EmployeeID   -- children of the previous level
)
SELECT EmployeeID, FirstName, Level, Path
FROM OrgChart
ORDER BY Path;
```

### Example 3: Filling missing days with zero sales  ([`example_3.sql`](example_3.sql))

```sql
WITH Days AS (
    SELECT CAST('2025-01-01' AS DATE) AS d
    UNION ALL
    SELECT DATEADD(day, 1, d) FROM Days WHERE d < '2025-01-31'
)
SELECT d.d AS SalesDate, COALESCE(SUM(o.Sales), 0) AS Sales
FROM Days AS d
LEFT JOIN Orders AS o ON o.OrderDate = d.d
GROUP BY d.d
ORDER BY d.d;
```

## Practice

1. Generate the multiplication table of 7 (7 × 1 … 7 × 10).
2. List all employees who report (directly or indirectly) to Anita.
3. Generate every month-start date of 2025.
4. What happens without the `WHERE n < 10`? Try it and read the error.

---

[⬅ Day 080](../Day-080-Multiple-and-Nested-CTEs-Non-Recursive/README.md) · [🏠 Home](../README.md) · [Day 082 ➡](../Day-082-CTE-vs-Subqueries-vs-Temp-Tables-vs-Views/README.md)
