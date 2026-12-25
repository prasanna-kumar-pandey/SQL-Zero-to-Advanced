# Day 084 · CTAS and Temporary Tables

_Advanced SQL Techniques_

## CTAS: Create Table As Select
Creates a **physical table** from a query result:
| Database | Syntax |
|----------|--------|
| SQL Server | `SELECT ... INTO NewTable FROM ...` |
| MySQL, PostgreSQL, Oracle, Snowflake | `CREATE TABLE NewTable AS SELECT ...` |
Unlike a view, the data is **stored** at that moment: fast to query, but it does not change when the source changes (refresh it by dropping and recreating, or with TRUNCATE + INSERT).

Uses: reporting snapshots, staging steps in ETL, backups before risky changes, persisting results of slow queries.

## Temporary tables (SQL Server)
| Name | Visible to | Dropped |
|------|-----------|---------|
| `#Temp` (local) | your session only | when the session ends (or `DROP TABLE #Temp`) |
| `##Temp` (global) | all sessions | when the creating session ends and no one uses it |
Stored in the **tempdb** database. Can have indexes and statistics. Use them to break a big job into steps.

PostgreSQL/MySQL: `CREATE TEMPORARY TABLE t AS SELECT ...`.

## Examples

### Example 1: CTAS with SELECT INTO  ([`example_1.sql`](example_1.sql))

```sql
DROP TABLE IF EXISTS Report_CategorySales;
SELECT p.Category, COUNT(*) AS Orders, SUM(o.Sales) AS Sales
INTO Report_CategorySales
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
GROUP BY p.Category;

SELECT * FROM Report_CategorySales ORDER BY Sales DESC;
DROP TABLE Report_CategorySales;
```

### Example 2: A CTAS snapshot does not follow later changes  ([`example_2.sql`](example_2.sql))

```sql
DROP TABLE IF EXISTS Snapshot_Orders;
SELECT COUNT(*) AS OrderCount INTO Snapshot_Orders FROM Orders;

INSERT INTO Orders (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, OrderStatus, Quantity, Sales, CreatedAt)
VALUES (1018, 103, 2, 4, '2025-06-20', 'Pending', 1, 2500, '2025-06-20 12:00:00');

SELECT (SELECT OrderCount FROM Snapshot_Orders) AS InSnapshot,
       (SELECT COUNT(*) FROM Orders)            AS InTableNow;
DROP TABLE Snapshot_Orders;
```

### Example 3: A step-by-step job with temp tables  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only] #temp tables
SELECT * INTO #Step1_Clean FROM Orders WHERE OrderStatus <> 'Cancelled';
SELECT CustomerID, SUM(Sales) AS Spent INTO #Step2_Totals FROM #Step1_Clean GROUP BY CustomerID;
CREATE INDEX IX_Totals_Spent ON #Step2_Totals (Spent);
SELECT c.FirstName, t.Spent
FROM #Step2_Totals AS t JOIN Customers AS c ON c.CustomerID = t.CustomerID
ORDER BY t.Spent DESC;
DROP TABLE #Step1_Clean;
DROP TABLE #Step2_Totals;
```

## Practice

1. Create a table of employees with their yearly salary using SELECT INTO.
2. Write question 1 with CREATE TABLE AS for PostgreSQL.
3. Open two query windows: can the second one see the first one's #temp table? And a ##temp table?
4. When is a CTAS table better than a view? When is it worse?

---

[⬅ Day 083](../Day-083-Views/README.md) · [🏠 Home](../README.md) · [Day 085 ➡](../Day-085-Stored-Procedures-Basics/README.md)
