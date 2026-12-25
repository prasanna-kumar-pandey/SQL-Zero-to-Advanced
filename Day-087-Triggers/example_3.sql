-- Day 087 · Triggers — Blocking a change with a trigger, and removing triggers
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
CREATE OR ALTER TRIGGER trg_Orders_NoDeleteDelivered ON Orders
AFTER DELETE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM deleted WHERE OrderStatus = 'Delivered')
    BEGIN
        ROLLBACK;
        THROW 50010, 'Delivered orders cannot be deleted', 1;
    END
END;
GO
BEGIN TRY
    DELETE FROM Orders WHERE OrderID = 1001;      -- delivered: blocked
END TRY
BEGIN CATCH
    PRINT ERROR_MESSAGE();
END CATCH;
GO
SELECT name, OBJECT_NAME(parent_id) AS OnTable FROM sys.triggers;
DROP TRIGGER IF EXISTS trg_Orders_NoDeleteDelivered;
DROP TRIGGER IF EXISTS trg_Employees_Insert;
DROP TRIGGER IF EXISTS trg_Employees_Salary;
