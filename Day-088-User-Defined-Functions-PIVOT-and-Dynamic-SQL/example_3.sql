-- Day 088 · User-Defined Functions, PIVOT and Dynamic SQL — Safe dynamic SQL with parameters
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
DECLARE @TableName SYSNAME = N'Customers';
DECLARE @Country VARCHAR(50) = 'India';
DECLARE @sql NVARCHAR(MAX) =
    N'SELECT COUNT(*) AS Rows_ FROM dbo.' + QUOTENAME(@TableName) + N' WHERE Country = @c;';
EXEC sp_executesql @sql, N'@c VARCHAR(50)', @c = @Country;   -- the value is a parameter, not text
