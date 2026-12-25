# Day 085 · Stored Procedures: Basics

_Advanced SQL Techniques_

## What is a stored procedure?
A **stored procedure** is a named set of SQL statements saved **in the database**, run with `EXEC`.
```sql
CREATE PROCEDURE dbo.GetCustomerSummary
AS
BEGIN
    SELECT COUNT(*) AS Customers, AVG(Score) AS AvgScore FROM Customers;
END;
GO
EXEC dbo.GetCustomerSummary;
```

## Why use procedures?
| Benefit | Meaning |
|---------|---------|
| **reuse** | write once, run many times from apps, jobs, reports |
| **security** | users can run the procedure without direct table rights |
| **performance** | the plan is cached; one network call runs many statements |
| **maintenance** | change the logic in one place |
| **transactions and error handling** | multi-step jobs that succeed or fail together |

## Commands
`CREATE PROCEDURE` (or `PROC`), `CREATE OR ALTER PROCEDURE`, `ALTER PROCEDURE`, `DROP PROCEDURE`, `EXEC name`, `sp_helptext name` (show code). `SET NOCOUNT ON;` at the start hides the "n rows affected" messages.

MySQL: `CREATE PROCEDURE ... BEGIN ... END` with `DELIMITER //`, run with `CALL`. PostgreSQL: `CREATE PROCEDURE ... LANGUAGE plpgsql AS $$ ... $$`, run with `CALL`, or functions.

## Examples

### Example 1: A first procedure  ([`example_1.sql`](example_1.sql))

```sql
-- [SQL Server only]
CREATE OR ALTER PROCEDURE dbo.GetSalesSummary
AS
BEGIN
    SET NOCOUNT ON;
    SELECT COUNT(*) AS Orders, SUM(Sales) AS TotalSales, AVG(Sales) AS AvgSale
    FROM Orders
    WHERE OrderStatus <> 'Cancelled';
END;
GO
EXEC dbo.GetSalesSummary;
```

### Example 2: A procedure with several result sets  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only]
CREATE OR ALTER PROCEDURE dbo.DailyReport
AS
BEGIN
    SET NOCOUNT ON;
    SELECT OrderStatus, COUNT(*) AS Orders FROM Orders GROUP BY OrderStatus;
    SELECT TOP 3 c.FirstName, SUM(o.Sales) AS Spent
    FROM Orders AS o JOIN Customers AS c ON o.CustomerID = c.CustomerID
    GROUP BY c.FirstName ORDER BY Spent DESC;
END;
GO
EXEC dbo.DailyReport;
```

### Example 3: Inspecting and removing procedures  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
SELECT name, create_date, modify_date FROM sys.procedures;
EXEC sp_helptext 'dbo.GetSalesSummary';
DROP PROCEDURE IF EXISTS dbo.GetSalesSummary;
DROP PROCEDURE IF EXISTS dbo.DailyReport;
```

## Practice

1. Create a procedure that lists all products with their times ordered.
2. Change it with CREATE OR ALTER to sort by sales.
3. Write the same procedure for MySQL.
4. List the procedures of ShopDB from `sys.procedures`.

---

[⬅ Day 084](../Day-084-CTAS-and-Temporary-Tables/README.md) · [🏠 Home](../README.md) · [Day 086 ➡](../Day-086-Stored-Procedures-Parameters-Variables-Control-Flow-and-Error-Handling/README.md)
