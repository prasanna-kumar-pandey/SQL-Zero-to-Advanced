-- Day 107 · Cursors and WHILE Loops vs. Set-Based SQL — A WHILE loop: batches and a number series
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
USE ShopDB;
GO
-- Print a small multiplication table
DECLARE @n INT = 1;
WHILE @n <= 5
BEGIN
    PRINT CONCAT('7 x ', @n, ' = ', 7 * @n);
    SET @n += 1;
END;
GO
-- Delete old log rows in batches of 1000 (keeps transactions short)
CREATE TABLE #big_log (id INT IDENTITY PRIMARY KEY, logged_at DATETIME2);
INSERT INTO #big_log (logged_at)
SELECT TOP (5000) DATEADD(minute, -ROW_NUMBER() OVER (ORDER BY (SELECT NULL)), SYSDATETIME())
FROM sys.all_objects AS a CROSS JOIN sys.all_objects AS b;

DECLARE @deleted INT = 1;
WHILE @deleted > 0
BEGIN
    DELETE TOP (1000) FROM #big_log WHERE logged_at < DATEADD(hour, -24, SYSDATETIME());
    SET @deleted = @@ROWCOUNT;
    PRINT CONCAT('Deleted ', @deleted, ' rows');
END;
DROP TABLE #big_log;
