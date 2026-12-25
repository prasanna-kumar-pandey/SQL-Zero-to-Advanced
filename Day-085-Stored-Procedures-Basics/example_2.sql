-- Day 085 · Stored Procedures: Basics — A procedure with several result sets
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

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
