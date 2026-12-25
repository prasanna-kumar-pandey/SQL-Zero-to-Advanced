-- Day 086 · Stored Procedures: Parameters, Variables, Control Flow and Error Handling — A safe order procedure with TRY/CATCH and a transaction
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
CREATE OR ALTER PROCEDURE dbo.PlaceOrder
    @OrderID INT, @CustomerID INT, @ProductID INT, @Quantity INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @Quantity <= 0
            THROW 50001, 'Quantity must be positive', 1;
        IF NOT EXISTS (SELECT 1 FROM Customers WHERE CustomerID = @CustomerID)
            THROW 50002, 'Unknown customer', 1;
        BEGIN TRANSACTION;
            INSERT INTO Orders (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, OrderStatus, Quantity, Sales, CreatedAt)
            SELECT @OrderID, @ProductID, @CustomerID, NULL, CAST(GETDATE() AS DATE), 'Pending',
                   @Quantity, @Quantity * Price, SYSDATETIME()
            FROM Products WHERE ProductID = @ProductID;
            IF @@ROWCOUNT = 0 THROW 50003, 'Unknown product', 1;
        COMMIT;
        PRINT 'Order placed';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;
        PRINT CONCAT('Order failed: ', ERROR_MESSAGE());
    END CATCH;
END;
GO
EXEC dbo.PlaceOrder @OrderID = 2001, @CustomerID = 2, @ProductID = 104, @Quantity = 2;   -- works
EXEC dbo.PlaceOrder @OrderID = 2002, @CustomerID = 99, @ProductID = 104, @Quantity = 1;  -- unknown customer
EXEC dbo.PlaceOrder @OrderID = 2003, @CustomerID = 2, @ProductID = 104, @Quantity = 0;   -- bad quantity
DROP PROCEDURE dbo.PlaceOrder;
