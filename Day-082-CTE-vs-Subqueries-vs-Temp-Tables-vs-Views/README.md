# Day 082 · CTE vs Subqueries vs Temp Tables vs Views

_Advanced SQL Techniques_

## Comparing the ways to reuse a result
| Tool | Lives | Stored? | Reuse | Best for |
|------|-------|---------|-------|----------|
| **Subquery** | inside one query | no | only where written | small one-off steps |
| **CTE** | one statement | no | several times in that statement | readable multi-step queries, recursion |
| **Temp table** `#T` | your session | **yes** (in tempdb) | many statements | big intermediate results, indexing them, step-by-step scripts |
| **Table variable** `@T` | one batch | yes (small) | the batch | tiny lists in procedures |
| **View** | permanent | no (only the query) | everyone, forever | shared business logic, security |
| **Table (CTAS)** | permanent | yes | everyone | snapshots, reporting tables |

## Rules of thumb
- Start with a **CTE** for readability.
- If the same heavy CTE is referenced many times or the query is slow, **materialise** it in a temp table (and maybe index it).
- If many queries need the same logic, make a **view** (Day 83).
- If the result must be fast for dashboards and can be slightly stale, store it as a **table** refreshed on a schedule.

## Examples

### Example 1: The same question as subquery and CTE  ([`example_1.sql`](example_1.sql))

```sql
-- Subquery: read inside-out
SELECT CustomerID, TotalSpent
FROM (SELECT CustomerID, SUM(Sales) AS TotalSpent FROM Orders GROUP BY CustomerID) AS t
WHERE TotalSpent > 30000;

-- CTE: read top-down
WITH t AS (SELECT CustomerID, SUM(Sales) AS TotalSpent FROM Orders GROUP BY CustomerID)
SELECT CustomerID, TotalSpent FROM t WHERE TotalSpent > 30000;
```

### Example 2: The same result as a temp table, reused by two queries  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only] #temp tables
SELECT CustomerID, SUM(Sales) AS TotalSpent
INTO #CustomerTotals
FROM Orders
GROUP BY CustomerID;

SELECT * FROM #CustomerTotals WHERE TotalSpent > 30000;
SELECT AVG(TotalSpent) AS AvgSpent FROM #CustomerTotals;
DROP TABLE #CustomerTotals;
```

### Example 3: A table variable for a small list  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only] table variables
DECLARE @VipCountries TABLE (Country VARCHAR(50));
INSERT INTO @VipCountries VALUES ('India'), ('USA');

SELECT c.FirstName, c.Country
FROM Customers AS c
JOIN @VipCountries AS v ON c.Country = v.Country;
```

## Practice

1. Write "products sold more than twice" as a subquery, a CTE and a temp table.
2. Which tool would you use for a monthly report used by 50 people? Why?
3. What happens to a #temp table when you close SSMS?
4. Can a CTE be used in two separate SELECT statements? Test it.

---

[⬅ Day 081](../Day-081-Recursive-CTEs-Sequences-and-Hierarchies/README.md) · [🏠 Home](../README.md) · [Day 083 ➡](../Day-083-Views/README.md)
