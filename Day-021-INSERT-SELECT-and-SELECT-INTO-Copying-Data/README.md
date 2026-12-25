# Day 021 · INSERT ... SELECT and SELECT INTO: Copying Data

_Data Manipulation (DML)_

## INSERT ... SELECT
Copies rows from a query into an **existing** table:
```sql
INSERT INTO TargetTable (ColA, ColB)
SELECT x, y FROM SourceTable WHERE ...;
```
The SELECT can join, filter, calculate and group. The number and types of columns must match.

## SELECT INTO (SQL Server) = CTAS
Creates a **new** table from a query result in one step:
```sql
SELECT columns
INTO NewTable
FROM Source WHERE ...;
```
- The new table gets the columns and types of the result (no keys, indexes or constraints).
- In MySQL/PostgreSQL the same is `CREATE TABLE NewTable AS SELECT ...` (CTAS: Day 84).

Typical uses: backups before a change, snapshot/report tables, moving data between staging and final tables.

## Examples

### Example 1: Copy a subset into an existing table  ([`example_1.sql`](example_1.sql))

```sql
DROP TABLE IF EXISTS Demo_IndianCustomers;
CREATE TABLE Demo_IndianCustomers (CustomerID INT, FullName VARCHAR(101), City VARCHAR(50));

INSERT INTO Demo_IndianCustomers (CustomerID, FullName, City)
SELECT CustomerID, CONCAT(FirstName, ' ', LastName), City
FROM Customers
WHERE Country = 'India';

SELECT * FROM Demo_IndianCustomers;
DROP TABLE Demo_IndianCustomers;
```

### Example 2: SELECT INTO: create a backup table instantly  ([`example_2.sql`](example_2.sql))

```sql
SELECT *
INTO Demo_Orders_Backup
FROM Orders;

SELECT COUNT(*) AS BackedUpRows FROM Demo_Orders_Backup;
DROP TABLE Demo_Orders_Backup;
```

### Example 3: A summary table built with SELECT INTO  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    ProductID,
    COUNT(*)    AS Orders,
    SUM(Sales)  AS TotalSales
INTO Demo_ProductSummary
FROM Orders
GROUP BY ProductID;

SELECT * FROM Demo_ProductSummary ORDER BY TotalSales DESC;
DROP TABLE Demo_ProductSummary;
```

## Practice

1. Copy all cancelled and pending orders into a new table with SELECT INTO.
2. Create a table `Demo_Archive` with the same columns as Orders and copy Orders older than April 2025 into it.
3. Make a table of employees with their yearly salary.
4. Write question 1 using CREATE TABLE ... AS for PostgreSQL.

---

[⬅ Day 020](../Day-020-INSERT-Adding-Rows/README.md) · [🏠 Home](../README.md) · [Day 022 ➡](../Day-022-UPDATE-Changing-Existing-Rows/README.md)
