-- Day 053 · Date and Time Functions: Getting Parts of a Date — Today, time parts and weekdays
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] GETDATE/weekday names depend on the server
SELECT GETDATE() AS Now, CAST(GETDATE() AS DATE) AS Today, SYSDATETIME() AS PreciseNow;
SELECT OrderID, CreatedAt,
       DATEPART(hour, CreatedAt)    AS HourCreated,
       DATENAME(weekday, OrderDate) AS DayName
FROM Orders
WHERE DATENAME(weekday, OrderDate) IN ('Saturday', 'Sunday');
