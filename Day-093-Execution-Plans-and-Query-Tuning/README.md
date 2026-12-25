# Day 093 · Execution Plans and Query Tuning

_Performance Optimization_

## What is an execution plan?
The **optimiser** turns your SQL into a plan of physical steps. Read it to see *why* a query is slow.
- **Estimated plan**: Ctrl+L in SSMS (without running).
- **Actual plan**: Ctrl+M, then run (with real row counts).
- Read it **right to left, top to bottom**; the arrow thickness shows rows.

## Operators to know
| Operator | Meaning |
|----------|---------|
| **Table Scan** / **Clustered Index Scan** | reads everything (fine for small tables, bad for big selective queries) |
| **Index Seek** | jumps directly to the rows: good |
| **Key Lookup** | after a seek, fetches missing columns from the table: many lookups → add INCLUDE columns |
| **Nested Loops / Hash Match / Merge Join** | the three join methods |
| **Sort**, **Hash Aggregate** | sorting / grouping (memory hungry) |

## Measuring
```sql
SET STATISTICS IO ON;     -- logical reads per table (lower = better)
SET STATISTICS TIME ON;   -- CPU and elapsed time
```

## SARGable predicates
A filter is **SARGable** (Search ARGument able) when an index can be used: the column stands **alone** on one side.
| Not SARGable | SARGable |
|--------------|----------|
| `WHERE YEAR(OrderDate) = 2025` | `WHERE OrderDate >= '2025-01-01' AND OrderDate < '2026-01-01'` |
| `WHERE Salary * 1.1 > 80000` | `WHERE Salary > 80000 / 1.1` |
| `WHERE LEFT(Name, 1) = 'A'` | `WHERE Name LIKE 'A%'` |
| `WHERE ISNULL(Status, '') = 'X'` | `WHERE Status = 'X'` |

MySQL/PostgreSQL: `EXPLAIN` / `EXPLAIN ANALYZE`.

## Examples

### Example 1: SARGable rewrites (same results)  ([`example_1.sql`](example_1.sql))

```sql
SELECT OrderID FROM Orders WHERE YEAR(OrderDate) = 2025 AND MONTH(OrderDate) = 4;
SELECT OrderID FROM Orders WHERE OrderDate >= '2025-04-01' AND OrderDate < '2025-05-01';

SELECT FirstName FROM Employees WHERE Salary * 1.1 > 80000;
SELECT FirstName FROM Employees WHERE Salary > 80000 / 1.1;

SELECT FirstName FROM Customers WHERE LEFT(FirstName, 1) = 'K';
SELECT FirstName FROM Customers WHERE FirstName LIKE 'K%';
```

### Example 2: Measuring reads and time  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only]
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
SELECT c.Country, SUM(o.Sales) AS Sales
FROM Orders AS o JOIN Customers AS c ON o.CustomerID = c.CustomerID
GROUP BY c.Country;
SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
-- Look at the Messages tab: "logical reads" per table
```

### Example 3: Showing the plan as text and using query hints carefully  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
SET SHOWPLAN_TEXT ON;
GO
SELECT OrderID, Sales FROM Orders WHERE CustomerID = 3;
GO
SET SHOWPLAN_TEXT OFF;
GO
-- Hints override the optimiser: use only after measuring
SELECT o.OrderID, c.FirstName
FROM Orders AS o
INNER HASH JOIN Customers AS c ON o.CustomerID = c.CustomerID
OPTION (RECOMPILE);
```

## Practice

1. Turn on the actual execution plan and run a join query. Which join operator is used?
2. Make `WHERE YEAR(JoinDate) = 2024` SARGable.
3. Create an index and compare the logical reads before and after.
4. What does a Key Lookup tell you, and how do you remove it?

---

[⬅ Day 092](../Day-092-Index-Management-Usage-Missing-Indexes-and-Fragmentation/README.md) · [🏠 Home](../README.md) · [Day 094 ➡](../Day-094-Partitions/README.md)
