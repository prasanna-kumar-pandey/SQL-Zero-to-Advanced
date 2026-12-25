# Day 088 · User-Defined Functions, PIVOT and Dynamic SQL

_Advanced SQL Techniques_

## User-defined functions (UDFs)
| Type | Returns | Example use |
|------|---------|-------------|
| **Scalar function** | one value | `dbo.fn_GST(Price)` |
| **Inline table-valued function (iTVF)** | a table (one SELECT) | a "view with parameters" |
| **Multi-statement TVF** | a table built step by step | rarely needed |
Functions can be used inside queries (procedures cannot), but must not change data. Scalar UDFs on millions of rows can be slow (SQL Server 2019+ inlines many of them).

## PIVOT and UNPIVOT (SQL Server)
`PIVOT` turns row values into columns (like the CASE technique of Day 60); `UNPIVOT` turns columns into rows.
```sql
SELECT * FROM (SELECT Category, MONTH(OrderDate) AS M, Sales FROM ...) s
PIVOT (SUM(Sales) FOR M IN ([1], [2], [3])) AS p;
```

## Dynamic SQL
Building a SQL statement as text and running it, e.g. when a table or column name is only known at run time:
```sql
DECLARE @sql NVARCHAR(MAX) = N'SELECT COUNT(*) FROM ' + QUOTENAME(@TableName);
EXEC sp_executesql @sql;
```
⚠️ Never concatenate **user input values** into SQL: that allows **SQL injection**. Pass values as parameters of `sp_executesql`, and wrap names with `QUOTENAME`.

## Examples

### Example 1: A scalar function and an inline table-valued function  ([`example_1.sql`](example_1.sql))

```sql
-- [SQL Server only]
CREATE OR ALTER FUNCTION dbo.fn_PriceWithGST (@Price DECIMAL(12,2), @Rate DECIMAL(5,2) = 18)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @Price * (1 + @Rate / 100);
END;
GO
CREATE OR ALTER FUNCTION dbo.fn_OrdersOfCustomer (@CustomerID INT)
RETURNS TABLE
AS
RETURN (
    SELECT OrderID, OrderDate, Sales FROM Orders WHERE CustomerID = @CustomerID
);
GO
SELECT ProductName, Price, dbo.fn_PriceWithGST(Price, DEFAULT) AS WithGST FROM Products;
SELECT * FROM dbo.fn_OrdersOfCustomer(1);
DROP FUNCTION dbo.fn_PriceWithGST;
DROP FUNCTION dbo.fn_OrdersOfCustomer;
```

### Example 2: PIVOT and UNPIVOT  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only]
SELECT Category, [1] AS Jan, [2] AS Feb, [3] AS Mar, [4] AS Apr, [5] AS May, [6] AS Jun
FROM (
    SELECT p.Category, MONTH(o.OrderDate) AS MonthNo, o.Sales
    FROM Orders AS o JOIN Products AS p ON o.ProductID = p.ProductID
) AS src
PIVOT (SUM(Sales) FOR MonthNo IN ([1], [2], [3], [4], [5], [6])) AS pvt;

SELECT FirstName, Detail, Value
FROM (SELECT FirstName, CAST(City AS VARCHAR(50)) AS City, CAST(Country AS VARCHAR(50)) AS Country FROM Customers) AS c
UNPIVOT (Value FOR Detail IN (City, Country)) AS u;
```

### Example 3: Safe dynamic SQL with parameters  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
DECLARE @TableName SYSNAME = N'Customers';
DECLARE @Country VARCHAR(50) = 'India';
DECLARE @sql NVARCHAR(MAX) =
    N'SELECT COUNT(*) AS Rows_ FROM dbo.' + QUOTENAME(@TableName) + N' WHERE Country = @c;';
EXEC sp_executesql @sql, N'@c VARCHAR(50)', @c = @Country;   -- the value is a parameter, not text
```

## Practice

1. A scalar function that returns 'Gold'/'Silver'/'Bronze' for a score.
2. An inline function returning the employees of a given department.
3. PIVOT the number of orders per status per month.
4. Explain SQL injection with the example `@Country = 'x'' OR 1=1 --'`.

---

[⬅ Day 087](../Day-087-Triggers/README.md) · [🏠 Home](../README.md) · [Day 089 ➡](../Day-089-Security-Logins-Users-Roles-GRANT-and-REVOKE-DCL/README.md)
