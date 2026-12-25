-- Day 085 · Stored Procedures: Basics — A first procedure
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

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
