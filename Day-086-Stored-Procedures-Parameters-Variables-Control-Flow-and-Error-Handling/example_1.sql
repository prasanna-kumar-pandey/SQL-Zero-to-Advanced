-- Day 086 · Stored Procedures: Parameters, Variables, Control Flow and Error Handling — Parameters with defaults
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
CREATE OR ALTER PROCEDURE dbo.GetCustomerSummary
    @Country VARCHAR(50) = 'India'
AS
BEGIN
    SET NOCOUNT ON;
    SELECT @Country AS Country, COUNT(*) AS Customers, AVG(Score) AS AvgScore
    FROM Customers
    WHERE Country = @Country;
END;
GO
EXEC dbo.GetCustomerSummary;                       -- uses the default
EXEC dbo.GetCustomerSummary @Country = 'Germany';
DROP PROCEDURE dbo.GetCustomerSummary;
