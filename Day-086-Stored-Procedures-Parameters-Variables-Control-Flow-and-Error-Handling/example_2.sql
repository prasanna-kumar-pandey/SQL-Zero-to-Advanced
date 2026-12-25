-- Day 086 · Stored Procedures: Parameters, Variables, Control Flow and Error Handling — Variables, IF/ELSE, PRINT and OUTPUT
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
CREATE OR ALTER PROCEDURE dbo.CheckCustomerData
    @Country VARCHAR(50),
    @MissingScores INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT @MissingScores = COUNT(*) FROM Customers WHERE Country = @Country AND Score IS NULL;
    IF @MissingScores > 0
    BEGIN
        PRINT CONCAT('Fixing ', @MissingScores, ' missing scores in ', @Country);
        UPDATE Customers SET Score = 0 WHERE Country = @Country AND Score IS NULL;
    END
    ELSE
        PRINT 'No missing scores found';
    SELECT FirstName, Score FROM Customers WHERE Country = @Country;
END;
GO
DECLARE @n INT;
EXEC dbo.CheckCustomerData @Country = 'Germany', @MissingScores = @n OUTPUT;
SELECT @n AS ScoresFixed;
DROP PROCEDURE dbo.CheckCustomerData;
